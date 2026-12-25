import 'dart:async';

import 'package:logger/logger.dart';

import '../../../../core/error/app_error.dart';
import '../entities/order.dart';
import '../entities/pending_update.dart';
import '../repositories/orders_repository.dart';
import 'retry_policy.dart';

typedef TimerFactory = Timer Function(Duration delay, void Function() callback);

class SyncQueue {
  SyncQueue({
    required this._repository,
    required this._logger,
    RetryPolicy? retryPolicy,
    TimerFactory? timerFactory,
  }) : _retryPolicy = retryPolicy ?? RetryPolicy(),
       _timerFactory = timerFactory ?? Timer.new;

  final OrdersRepository _repository;
  final Logger _logger;
  final RetryPolicy _retryPolicy;
  final TimerFactory _timerFactory;

  void Function(OrderUpdateResult? result)? onChanged;

  List<PendingUpdate> _items = const [];
  Future<void>? _initFuture;
  bool _isSyncing = false;
  Timer? _retryTimer;
  String? _lastError;

  List<PendingUpdate> get items => List.unmodifiable(_items);
  bool get isSyncing => _isSyncing;
  String? get lastError => _lastError;

  Future<void> initialize() {
    return _initFuture ??= () async {
      _items = List<PendingUpdate>.from(await _repository.getPendingUpdates());
      onChanged?.call(null);
    }();
  }

  Future<PendingUpdate> enqueue({
    required String orderId,
    required OrderStatus targetStatus,
  }) async {
    await initialize();

    // Ignore rapid double-taps for the same status on the same order.
    final last = _items.where((i) => i.orderId == orderId).lastOrNull;
    if (last != null && last.targetStatus == targetStatus) {
      return last;
    }

    final update = PendingUpdate(
      idempotencyKey: generateIdempotencyKey(),
      orderId: orderId,
      targetStatus: targetStatus,
      createdAt: DateTime.now().toUtc(),
    );

    final next = [..._items, update];
    await _repository.savePendingUpdates(next);
    _items = next;
    _logger.i('Queued $orderId -> ${targetStatus.wireValue}');
    onChanged?.call(null);
    return update;
  }

  Future<void> flush() async {
    await initialize();
    if (_items.isEmpty || _isSyncing || (_retryTimer?.isActive ?? false)) {
      return;
    }

    _isSyncing = true;
    _lastError = null;
    onChanged?.call(null);

    try {
      while (_items.isNotEmpty) {
        final head = _items.first;
        try {
          final result = await _repository.updateOrderStatus(
            orderId: head.orderId,
            status: head.targetStatus,
            idempotencyKey: head.idempotencyKey,
          );

          final remaining = switch (result) {
            OrderUpdateSuccess() =>
              _items.where((i) => i.idempotencyKey != head.idempotencyKey).toList(),
            // On 409 conflict, drop this update and any later queued steps for the same order.
            OrderUpdateConflict() =>
              _items.where((i) => i.orderId != head.orderId).toList(),
          };
          await _repository.savePendingUpdates(remaining);
          _items = remaining;
          onChanged?.call(result);
        } on AppError catch (error, stackTrace) {
          if (error.isRetryable) {
            await _scheduleRetry(head, error);
            break;
          }
          _logger.e(
            'Dropping non-retryable update for ${head.orderId}',
            error: error,
            stackTrace: stackTrace,
          );
          final remaining = _items
              .where((i) => i.idempotencyKey != head.idempotencyKey)
              .toList();
          await _repository.savePendingUpdates(remaining);
          _items = remaining;
          _lastError = error.message;
          onChanged?.call(null);
        } catch (error, stackTrace) {
          _logger.e('Unexpected sync error', error: error, stackTrace: stackTrace);
          await _scheduleRetry(head, const UnknownError(message: 'Sync failed.'));
          break;
        }
      }
    } finally {
      _isSyncing = false;
      onChanged?.call(null);
    }
  }

  Future<void> _scheduleRetry(PendingUpdate head, AppError error) async {
    final retryAfter = error is RateLimitError ? error.retryAfter : null;
    final delay = _retryPolicy.nextDelay(
      attempt: head.attempts,
      retryAfter: retryAfter,
    );

    final updated = [
      for (final item in _items)
        item.idempotencyKey == head.idempotencyKey
            ? head.copyWith(attempts: head.attempts + 1)
            : item,
    ];
    await _repository.savePendingUpdates(updated);
    _items = updated;

    _lastError = error.message;
    _logger.w('Retrying ${head.orderId} in ${delay.inMilliseconds}ms', error: error);

    _retryTimer?.cancel();
    _retryTimer = _timerFactory(delay, () {
      _retryTimer = null;
      unawaited(flush());
    });
  }

  void dispose() {
    _retryTimer?.cancel();
    _retryTimer = null;
    onChanged = null;
  }
}
