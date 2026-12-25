import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:delivery_partner_app/core/error/app_error.dart';
import 'package:delivery_partner_app/features/orders/data/datasources/orders_local_datasource.dart';
import 'package:delivery_partner_app/features/orders/data/datasources/orders_remote_datasource.dart';
import 'package:delivery_partner_app/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:delivery_partner_app/features/orders/domain/entities/order.dart';
import 'package:delivery_partner_app/features/orders/domain/repositories/orders_repository.dart';
import 'package:delivery_partner_app/features/orders/domain/services/retry_policy.dart';
import 'package:delivery_partner_app/features/orders/domain/services/sync_queue.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:logger/logger.dart';
import 'package:mocktail/mocktail.dart';

class _MockOrdersRepository extends Mock implements OrdersRepository {}

class _MockRemoteDataSource extends Mock implements OrdersRemoteDataSource {}

Logger _silentLogger() => Logger(level: Level.off);

void main() {
  setUpAll(() {
    registerFallbackValue(OrderStatus.assigned);
  });

  test('retries with exponential backoff, jitter, Retry-After, and same key', () async {
    final policy = RetryPolicy(random: Random(42));
    expect(policy.nextDelay(attempt: 0).inMilliseconds, inInclusiveRange(750, 1250));
    expect(policy.nextDelay(attempt: 1).inMilliseconds, inInclusiveRange(1500, 2500));
    expect(policy.nextDelay(attempt: 5).inMilliseconds, inInclusiveRange(22500, 30000));

    final repo = _MockOrdersRepository();
    when(repo.getPendingUpdates).thenAnswer((_) async => const []);
    when(() => repo.savePendingUpdates(any())).thenAnswer((_) async {});

    var attempt = 0;
    when(
      () => repo.updateOrderStatus(
        orderId: any(named: 'orderId'),
        status: any(named: 'status'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {
      attempt++;
      if (attempt == 1) throw const ServerError(statusCode: 503);
      if (attempt == 2) {
        throw const RateLimitError(retryAfter: Duration(seconds: 5));
      }
      return OrderUpdateSuccess(
        _order('ORD-0001', status: OrderStatus.pickedUp, version: 2),
      );
    });

    final timers = <_FakeTimer>[];
    final queue = SyncQueue(
      repository: repo,
      logger: _silentLogger(),
      retryPolicy: RetryPolicy(random: Random(7)),
      timerFactory: (delay, cb) {
        final timer = _FakeTimer(delay, cb);
        timers.add(timer);
        return timer;
      },
    );

    final queued = await queue.enqueue(
      orderId: 'ORD-0001',
      targetStatus: OrderStatus.pickedUp,
    );

    // Attempt 1 hits 503 -> schedules exponential backoff.
    await queue.flush();
    expect(timers.single.delay.inMilliseconds, inInclusiveRange(750, 1250));

    // Attempt 2 hits 429 -> schedules exact Retry-After: 5s.
    timers.last.fire();
    await Future<void>.delayed(Duration.zero);
    expect(timers.last.delay, const Duration(seconds: 5));

    // Flushing again during the 429 wait must not fire an early request.
    await queue.flush();
    expect(attempt, 2);

    // Attempt 3 succeeds after timer fires, reusing the exact same key.
    timers.last.fire();
    await Future<void>.delayed(Duration.zero);

    expect(queue.items, isEmpty);
    verify(
      () => repo.updateOrderStatus(
        orderId: 'ORD-0001',
        status: OrderStatus.pickedUp,
        idempotencyKey: queued.idempotencyKey,
      ),
    ).called(3);

    queue.dispose();
  });

  test('drops stale and dependent updates on 409 conflict and syncs other orders', () async {
    final repo = _MockOrdersRepository();
    when(repo.getPendingUpdates).thenAnswer((_) async => const []);
    when(() => repo.savePendingUpdates(any())).thenAnswer((_) async {});

    final cancelled = _order('ORD-0001', status: OrderStatus.cancelled, version: 2);
    when(
      () => repo.updateOrderStatus(
        orderId: 'ORD-0001',
        status: OrderStatus.pickedUp,
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer(
      (_) async => OrderUpdateConflict(
        message: 'Order ORD-0001 was cancelled.',
        serverOrder: cancelled,
      ),
    );
    when(
      () => repo.updateOrderStatus(
        orderId: 'ORD-0002',
        status: OrderStatus.pickedUp,
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer(
      (_) async => OrderUpdateSuccess(
        _order('ORD-0002', status: OrderStatus.pickedUp, version: 2),
      ),
    );

    final conflicts = <OrderUpdateConflict>[];
    final queue = SyncQueue(repository: repo, logger: _silentLogger())
      ..onChanged = (result) {
        if (result is OrderUpdateConflict) conflicts.add(result);
      };

    await queue.enqueue(orderId: 'ORD-0001', targetStatus: OrderStatus.pickedUp);
    await queue.enqueue(orderId: 'ORD-0001', targetStatus: OrderStatus.delivered);
    await queue.enqueue(orderId: 'ORD-0002', targetStatus: OrderStatus.pickedUp);

    await queue.flush();

    expect(queue.items, isEmpty);
    expect(conflicts.single.serverOrder.status, OrderStatus.cancelled);
    verifyNever(
      () => repo.updateOrderStatus(
        orderId: 'ORD-0001',
        status: OrderStatus.delivered,
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    );
    verify(
      () => repo.updateOrderStatus(
        orderId: 'ORD-0002',
        status: OrderStatus.pickedUp,
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).called(1);

    queue.dispose();
  });

  test('offline queue survives Hive close and reopen in FIFO order', () async {
    final tempDir = await Directory.systemTemp.createTemp('hive_queue_test_');
    addTearDown(() async {
      await Hive.close();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    // Session 1: enqueue offline against real Hive CE storage, then close Hive.
    final local1 = await OrdersLocalDataSource.open(storagePath: tempDir.path);
    final queue1 = SyncQueue(
      repository: OrdersRepositoryImpl(_MockRemoteDataSource(), local1),
      logger: _silentLogger(),
    );
    final first = await queue1.enqueue(
      orderId: 'ORD-0001',
      targetStatus: OrderStatus.pickedUp,
    );
    final second = await queue1.enqueue(
      orderId: 'ORD-0001',
      targetStatus: OrderStatus.delivered,
    );
    queue1.dispose();
    await local1.close();
    await Hive.close();

    // Session 2: reopen from disk and flush online with mocked remote.
    final local2 = await OrdersLocalDataSource.open(storagePath: tempDir.path);
    final remote = _MockRemoteDataSource();
    when(
      () => remote.updateOrderStatus(
        orderId: any(named: 'orderId'),
        status: any(named: 'status'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((inv) async {
      final id = inv.namedArguments[#orderId] as String;
      final status = inv.namedArguments[#status] as OrderStatus;
      return OrderUpdateSuccess(_order(id, status: status, version: 2));
    });

    final queue2 = SyncQueue(
      repository: OrdersRepositoryImpl(remote, local2),
      logger: _silentLogger(),
    );

    await queue2.initialize();
    expect(
      queue2.items.map((e) => (e.orderId, e.targetStatus, e.idempotencyKey)),
      [
        ('ORD-0001', OrderStatus.pickedUp, first.idempotencyKey),
        ('ORD-0001', OrderStatus.delivered, second.idempotencyKey),
      ],
    );

    await queue2.flush();

    expect(queue2.items, isEmpty);
    expect(await local2.getPendingUpdates(), isEmpty);
    verifyInOrder([
      () => remote.updateOrderStatus(
        orderId: 'ORD-0001',
        status: OrderStatus.pickedUp,
        idempotencyKey: first.idempotencyKey,
      ),
      () => remote.updateOrderStatus(
        orderId: 'ORD-0001',
        status: OrderStatus.delivered,
        idempotencyKey: second.idempotencyKey,
      ),
    ]);

    queue2.dispose();
    await local2.close();
  });
}

Order _order(
  String id, {
  OrderStatus status = OrderStatus.assigned,
  int version = 1,
}) {
  return Order(
    id: id,
    customerName: 'Test Customer',
    address: '12 Main Rd',
    status: status,
    version: version,
    updatedAt: DateTime.utc(2026, 12, 25),
  );
}

class _FakeTimer implements Timer {
  _FakeTimer(this.delay, this._callback);

  final Duration delay;
  final void Function() _callback;
  bool _active = true;

  void fire() {
    if (_active) {
      _active = false;
      _callback();
    }
  }

  @override
  void cancel() => _active = false;

  @override
  bool get isActive => _active;

  @override
  int get tick => 0;
}
