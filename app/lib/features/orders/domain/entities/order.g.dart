// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  id: json['id'] as String,
  customerName: json['customerName'] as String,
  address: json['address'] as String,
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  version: (json['version'] as num?)?.toInt() ?? 1,
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'id': instance.id,
  'customerName': instance.customerName,
  'address': instance.address,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'version': instance.version,
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$OrderStatusEnumMap = {
  OrderStatus.assigned: 'assigned',
  OrderStatus.pickedUp: 'picked_up',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
  OrderStatus.reassigned: 'reassigned',
};

_OrdersPageResult _$OrdersPageResultFromJson(Map<String, dynamic> json) =>
    _OrdersPageResult(
      orders:
          (json['orders'] as List<dynamic>?)
              ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Order>[],
      nextCursor: json['nextCursor'] as String?,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OrdersPageResultToJson(_OrdersPageResult instance) =>
    <String, dynamic>{
      'orders': instance.orders,
      'nextCursor': instance.nextCursor,
      'total': instance.total,
    };

_OrderUpdateResponse _$OrderUpdateResponseFromJson(Map<String, dynamic> json) =>
    _OrderUpdateResponse(
      order: Order.fromJson(json['order'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderUpdateResponseToJson(
  _OrderUpdateResponse instance,
) => <String, dynamic>{'order': instance.order};
