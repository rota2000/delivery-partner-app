import 'package:freezed_annotation/freezed_annotation.dart';

import '../entities/order.dart';
import '../entities/pending_update.dart';

part 'orders_repository.freezed.dart';

@freezed
sealed class OrderUpdateResult with _$OrderUpdateResult {
  const factory OrderUpdateResult.success(Order order) = OrderUpdateSuccess;

  const factory OrderUpdateResult.conflict({
    required String message,
    required Order serverOrder,
  }) = OrderUpdateConflict;
}

abstract interface class OrdersRepository {
  Future<OrdersPageResult> fetchOrders({String? cursor, int limit = 50});

  Future<OrderUpdateResult> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
    required String idempotencyKey,
  });

  Future<List<PendingUpdate>> getPendingUpdates();
  Future<void> savePendingUpdates(List<PendingUpdate> updates);
}
