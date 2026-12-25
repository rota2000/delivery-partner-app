import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'order.dart';

part 'pending_update.freezed.dart';
part 'pending_update.g.dart';

@freezed
abstract class PendingUpdate with _$PendingUpdate {
  const factory PendingUpdate({
    required String idempotencyKey,
    required String orderId,
    required OrderStatus targetStatus,
    required DateTime createdAt,
    @Default(0) int attempts,
  }) = _PendingUpdate;

  factory PendingUpdate.fromJson(Map<String, dynamic> json) =>
      _$PendingUpdateFromJson(json);
}

String generateIdempotencyKey() {
  final rng = Random.secure();
  final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}
