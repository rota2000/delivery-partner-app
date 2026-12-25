import 'package:freezed_annotation/freezed_annotation.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@JsonEnum(valueField: 'wireValue')
enum OrderStatus {
  assigned('assigned', 'Assigned'),
  pickedUp('picked_up', 'Picked up'),
  delivered('delivered', 'Delivered'),
  cancelled('cancelled', 'Cancelled'),
  reassigned('reassigned', 'Reassigned');

  const OrderStatus(this.wireValue, this.label);

  final String wireValue;
  final String label;

  bool get isTerminalConflict =>
      this == OrderStatus.cancelled || this == OrderStatus.reassigned;

  OrderStatus? get nextPartnerStatus => switch (this) {
    OrderStatus.assigned => OrderStatus.pickedUp,
    OrderStatus.pickedUp => OrderStatus.delivered,
    OrderStatus.delivered ||
    OrderStatus.cancelled ||
    OrderStatus.reassigned => null,
  };

  String? get nextActionLabel {
    final next = nextPartnerStatus;
    return next == null ? null : 'Mark ${next.label.toLowerCase()}';
  }
}

@freezed
abstract class Order with _$Order {
  const factory Order({
    required String id,
    required String customerName,
    required String address,
    required OrderStatus status,
    @Default(1) int version,
    required DateTime updatedAt,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

@freezed
abstract class OrdersPageResult with _$OrdersPageResult {
  const factory OrdersPageResult({
    @Default(<Order>[]) List<Order> orders,
    String? nextCursor,
    @Default(0) int total,
  }) = _OrdersPageResult;

  factory OrdersPageResult.fromJson(Map<String, dynamic> json) =>
      _$OrdersPageResultFromJson(json);
}

@freezed
abstract class OrderUpdateResponse with _$OrderUpdateResponse {
  const factory OrderUpdateResponse({required Order order}) =
      _OrderUpdateResponse;

  factory OrderUpdateResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderUpdateResponseFromJson(json);
}
