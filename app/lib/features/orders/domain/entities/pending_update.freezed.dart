// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingUpdate {

 String get idempotencyKey; String get orderId; OrderStatus get targetStatus; DateTime get createdAt; int get attempts;
/// Create a copy of PendingUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingUpdateCopyWith<PendingUpdate> get copyWith => _$PendingUpdateCopyWithImpl<PendingUpdate>(this as PendingUpdate, _$identity);

  /// Serializes this PendingUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingUpdate&&(identical(other.idempotencyKey, _this.idempotencyKey) || other.idempotencyKey == _this.idempotencyKey)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.targetStatus, _this.targetStatus) || other.targetStatus == _this.targetStatus)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.attempts, _this.attempts) || other.attempts == _this.attempts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingUpdate;
  return Object.hash(runtimeType,_this.idempotencyKey,_this.orderId,_this.targetStatus,_this.createdAt,_this.attempts);
}

@override
String toString() {
  final _this = this as PendingUpdate;
  return 'PendingUpdate(idempotencyKey: ${_this.idempotencyKey}, orderId: ${_this.orderId}, targetStatus: ${_this.targetStatus}, createdAt: ${_this.createdAt}, attempts: ${_this.attempts})';
}


}

/// @nodoc
abstract mixin class $PendingUpdateCopyWith<$Res>  {
  factory $PendingUpdateCopyWith(PendingUpdate value, $Res Function(PendingUpdate) _then) = _$PendingUpdateCopyWithImpl;
@useResult
$Res call({
 String idempotencyKey, String orderId, OrderStatus targetStatus, DateTime createdAt, int attempts
});




}
/// @nodoc
class _$PendingUpdateCopyWithImpl<$Res>
    implements $PendingUpdateCopyWith<$Res> {
  _$PendingUpdateCopyWithImpl(this._self, this._then);

  final PendingUpdate _self;
  final $Res Function(PendingUpdate) _then;

/// Create a copy of PendingUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idempotencyKey = null,Object? orderId = null,Object? targetStatus = null,Object? createdAt = null,Object? attempts = null,}) {
  return _then(PendingUpdate(
idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,targetStatus: null == targetStatus ? _self.targetStatus : targetStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingUpdate].
extension PendingUpdatePatterns on PendingUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingUpdate value)  $default,){
final _that = this;
switch (_that) {
case _PendingUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _PendingUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String idempotencyKey,  String orderId,  OrderStatus targetStatus,  DateTime createdAt,  int attempts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingUpdate() when $default != null:
return $default(_that.idempotencyKey,_that.orderId,_that.targetStatus,_that.createdAt,_that.attempts);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String idempotencyKey,  String orderId,  OrderStatus targetStatus,  DateTime createdAt,  int attempts)  $default,) {final _that = this;
switch (_that) {
case _PendingUpdate():
return $default(_that.idempotencyKey,_that.orderId,_that.targetStatus,_that.createdAt,_that.attempts);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String idempotencyKey,  String orderId,  OrderStatus targetStatus,  DateTime createdAt,  int attempts)?  $default,) {final _that = this;
switch (_that) {
case _PendingUpdate() when $default != null:
return $default(_that.idempotencyKey,_that.orderId,_that.targetStatus,_that.createdAt,_that.attempts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingUpdate implements PendingUpdate {
  const _PendingUpdate({required this.idempotencyKey, required this.orderId, required this.targetStatus, required this.createdAt, this.attempts = 0});
  factory _PendingUpdate.fromJson(Map<String, dynamic> json) => _$PendingUpdateFromJson(json);

@override final  String idempotencyKey;
@override final  String orderId;
@override final  OrderStatus targetStatus;
@override final  DateTime createdAt;
@override@JsonKey() final  int attempts;

/// Create a copy of PendingUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingUpdateCopyWith<_PendingUpdate> get copyWith => __$PendingUpdateCopyWithImpl<_PendingUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingUpdate&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.targetStatus, targetStatus) || other.targetStatus == targetStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.attempts, attempts) || other.attempts == attempts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,idempotencyKey,orderId,targetStatus,createdAt,attempts);
}

@override
String toString() {
    return 'PendingUpdate(idempotencyKey: $idempotencyKey, orderId: $orderId, targetStatus: $targetStatus, createdAt: $createdAt, attempts: $attempts)';
}


}

/// @nodoc
abstract mixin class _$PendingUpdateCopyWith<$Res> implements $PendingUpdateCopyWith<$Res> {
  factory _$PendingUpdateCopyWith(_PendingUpdate value, $Res Function(_PendingUpdate) _then) = __$PendingUpdateCopyWithImpl;
@override @useResult
$Res call({
 String idempotencyKey, String orderId, OrderStatus targetStatus, DateTime createdAt, int attempts
});




}
/// @nodoc
class __$PendingUpdateCopyWithImpl<$Res>
    implements _$PendingUpdateCopyWith<$Res> {
  __$PendingUpdateCopyWithImpl(this._self, this._then);

  final _PendingUpdate _self;
  final $Res Function(_PendingUpdate) _then;

/// Create a copy of PendingUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idempotencyKey = null,Object? orderId = null,Object? targetStatus = null,Object? createdAt = null,Object? attempts = null,}) {
  return _then(_PendingUpdate(
idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,targetStatus: null == targetStatus ? _self.targetStatus : targetStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
