// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PendingUpdate _$PendingUpdateFromJson(Map<String, dynamic> json) =>
    _PendingUpdate(
      idempotencyKey: json['idempotencyKey'] as String,
      orderId: json['orderId'] as String,
      targetStatus: $enumDecode(_$OrderStatusEnumMap, json['targetStatus']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      attempts: (json['attempts'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PendingUpdateToJson(_PendingUpdate instance) =>
    <String, dynamic>{
      'idempotencyKey': instance.idempotencyKey,
      'orderId': instance.orderId,
      'targetStatus': _$OrderStatusEnumMap[instance.targetStatus]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'attempts': instance.attempts,
    };

const _$OrderStatusEnumMap = {
  OrderStatus.assigned: 'assigned',
  OrderStatus.pickedUp: 'picked_up',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
  OrderStatus.reassigned: 'reassigned',
};
