import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/app_error.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/orders_repository.dart';
import 'orders_api.dart';

@lazySingleton
class OrdersRemoteDataSource {
  OrdersRemoteDataSource(this._api);

  final OrdersApi _api;

  Future<OrdersPageResult> fetchOrders({String? cursor, int limit = 50}) async {
    try {
      return await _api.getOrders(
        cursor: cursor != null && cursor.isNotEmpty ? cursor : null,
        limit: limit,
      );
    } on DioException catch (err) {
      throw mapDioException(err);
    }
  }

  Future<OrderUpdateResult> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
    required String idempotencyKey,
  }) async {
    try {
      final response = await _api.updateOrderStatus(orderId, idempotencyKey, {
        'status': status.wireValue,
      });
      return OrderUpdateSuccess(response.order);
    } on DioException catch (err) {
      final appError = mapDioException(err);
      if (appError is ConflictError) {
        final rawOrder = appError.serverPayload?['order'];
        if (rawOrder is Map) {
          return OrderUpdateConflict(
            message: appError.message,
            serverOrder: Order.fromJson(rawOrder.cast<String, dynamic>()),
          );
        }
      }
      throw appError;
    }
  }
}
