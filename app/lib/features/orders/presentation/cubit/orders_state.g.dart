// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrdersState _$OrdersStateFromJson(Map<String, dynamic> json) => _OrdersState(
  hasLoadedOnce: json['hasLoadedOnce'] as bool? ?? false,
  orderIds:
      (json['orderIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  ordersById:
      (json['ordersById'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, Order.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, Order>{},
  totalOrders: (json['totalOrders'] as num?)?.toInt() ?? 0,
  lastSyncedAt: json['lastSyncedAt'] == null
      ? null
      : DateTime.parse(json['lastSyncedAt'] as String),
);

Map<String, dynamic> _$OrdersStateToJson(_OrdersState instance) =>
    <String, dynamic>{
      'hasLoadedOnce': instance.hasLoadedOnce,
      'orderIds': instance.orderIds,
      'ordersById': instance.ordersById.map((k, e) => MapEntry(k, e.toJson())),
      'totalOrders': instance.totalOrders,
      'lastSyncedAt': instance.lastSyncedAt?.toIso8601String(),
    };
