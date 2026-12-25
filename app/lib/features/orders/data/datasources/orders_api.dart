import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../domain/entities/order.dart';

part 'orders_api.g.dart';

@RestApi()
abstract class OrdersApi {
  factory OrdersApi(Dio dio, {String? baseUrl}) = _OrdersApi;

  @GET('/orders')
  Future<OrdersPageResult> getOrders({
    @Query('cursor') String? cursor,
    @Query('limit') int limit = 50,
  });

  @POST('/orders/{id}/status')
  Future<OrderUpdateResponse> updateOrderStatus(
    @Path('id') String orderId,
    @Header('Idempotency-Key') String idempotencyKey,
    @Body() Map<String, dynamic> body,
  );
}
