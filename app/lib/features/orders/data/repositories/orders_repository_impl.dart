import 'package:injectable/injectable.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/pending_update.dart';
import '../../domain/repositories/orders_repository.dart';
import '../datasources/orders_local_datasource.dart';
import '../datasources/orders_remote_datasource.dart';

@LazySingleton(as: OrdersRepository)
class OrdersRepositoryImpl implements OrdersRepository {
  OrdersRepositoryImpl(this._remote, this._local);

  final OrdersRemoteDataSource _remote;
  final OrdersLocalDataSource _local;

  @override
  Future<OrdersPageResult> fetchOrders({String? cursor, int limit = 50}) {
    return _remote.fetchOrders(cursor: cursor, limit: limit);
  }

  @override
  Future<OrderUpdateResult> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
    required String idempotencyKey,
  }) {
    return _remote.updateOrderStatus(
      orderId: orderId,
      status: status,
      idempotencyKey: idempotencyKey,
    );
  }

  @override
  Future<List<PendingUpdate>> getPendingUpdates() => _local.getPendingUpdates();

  @override
  Future<void> savePendingUpdates(List<PendingUpdate> updates) =>
      _local.savePendingUpdates(updates);
}
