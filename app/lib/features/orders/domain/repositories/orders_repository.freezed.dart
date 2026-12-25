// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderUpdateResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderUpdateResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderUpdateResult()';
}


}

/// @nodoc
class $OrderUpdateResultCopyWith<$Res>  {
$OrderUpdateResultCopyWith(OrderUpdateResult _, $Res Function(OrderUpdateResult) __);
}


/// Adds pattern-matching-related methods to [OrderUpdateResult].
extension OrderUpdateResultPatterns on OrderUpdateResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderUpdateSuccess value)?  success,TResult Function( OrderUpdateConflict value)?  conflict,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderUpdateSuccess() when success != null:
return success(_that);case OrderUpdateConflict() when conflict != null:
return conflict(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderUpdateSuccess value)  success,required TResult Function( OrderUpdateConflict value)  conflict,}){
final _that = this;
switch (_that) {
case OrderUpdateSuccess():
return success(_that);case OrderUpdateConflict():
return conflict(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderUpdateSuccess value)?  success,TResult? Function( OrderUpdateConflict value)?  conflict,}){
final _that = this;
switch (_that) {
case OrderUpdateSuccess() when success != null:
return success(_that);case OrderUpdateConflict() when conflict != null:
return conflict(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Order order)?  success,TResult Function( String message,  Order serverOrder)?  conflict,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderUpdateSuccess() when success != null:
return success(_that.order);case OrderUpdateConflict() when conflict != null:
return conflict(_that.message,_that.serverOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Order order)  success,required TResult Function( String message,  Order serverOrder)  conflict,}) {final _that = this;
switch (_that) {
case OrderUpdateSuccess():
return success(_that.order);case OrderUpdateConflict():
return conflict(_that.message,_that.serverOrder);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Order order)?  success,TResult? Function( String message,  Order serverOrder)?  conflict,}) {final _that = this;
switch (_that) {
case OrderUpdateSuccess() when success != null:
return success(_that.order);case OrderUpdateConflict() when conflict != null:
return conflict(_that.message,_that.serverOrder);case _:
  return null;

}
}

}

/// @nodoc


class OrderUpdateSuccess implements OrderUpdateResult {
  const OrderUpdateSuccess(this.order);
  

 final  Order order;

/// Create a copy of OrderUpdateResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderUpdateSuccessCopyWith<OrderUpdateSuccess> get copyWith => _$OrderUpdateSuccessCopyWithImpl<OrderUpdateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderUpdateSuccess&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrderUpdateResult.success(order: $order)';
}


}

/// @nodoc
abstract mixin class $OrderUpdateSuccessCopyWith<$Res> implements $OrderUpdateResultCopyWith<$Res> {
  factory $OrderUpdateSuccessCopyWith(OrderUpdateSuccess value, $Res Function(OrderUpdateSuccess) _then) = _$OrderUpdateSuccessCopyWithImpl;
@useResult
$Res call({
 Order order
});


$OrderCopyWith<$Res> get order;

}
/// @nodoc
class _$OrderUpdateSuccessCopyWithImpl<$Res>
    implements $OrderUpdateSuccessCopyWith<$Res> {
  _$OrderUpdateSuccessCopyWithImpl(this._self, this._then);

  final OrderUpdateSuccess _self;
  final $Res Function(OrderUpdateSuccess) _then;

/// Create a copy of OrderUpdateResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(OrderUpdateSuccess(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,
  ));
}

/// Create a copy of OrderUpdateResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res> get order {
  
  return $OrderCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}

/// @nodoc


class OrderUpdateConflict implements OrderUpdateResult {
  const OrderUpdateConflict({required this.message, required this.serverOrder});
  

 final  String message;
 final  Order serverOrder;

/// Create a copy of OrderUpdateResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderUpdateConflictCopyWith<OrderUpdateConflict> get copyWith => _$OrderUpdateConflictCopyWithImpl<OrderUpdateConflict>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderUpdateConflict&&(identical(other.message, message) || other.message == message)&&(identical(other.serverOrder, serverOrder) || other.serverOrder == serverOrder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,serverOrder);
}

@override
String toString() {
    return 'OrderUpdateResult.conflict(message: $message, serverOrder: $serverOrder)';
}


}

/// @nodoc
abstract mixin class $OrderUpdateConflictCopyWith<$Res> implements $OrderUpdateResultCopyWith<$Res> {
  factory $OrderUpdateConflictCopyWith(OrderUpdateConflict value, $Res Function(OrderUpdateConflict) _then) = _$OrderUpdateConflictCopyWithImpl;
@useResult
$Res call({
 String message, Order serverOrder
});


$OrderCopyWith<$Res> get serverOrder;

}
/// @nodoc
class _$OrderUpdateConflictCopyWithImpl<$Res>
    implements $OrderUpdateConflictCopyWith<$Res> {
  _$OrderUpdateConflictCopyWithImpl(this._self, this._then);

  final OrderUpdateConflict _self;
  final $Res Function(OrderUpdateConflict) _then;

/// Create a copy of OrderUpdateResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? serverOrder = null,}) {
  return _then(OrderUpdateConflict(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,serverOrder: null == serverOrder ? _self.serverOrder : serverOrder // ignore: cast_nullable_to_non_nullable
as Order,
  ));
}

/// Create a copy of OrderUpdateResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res> get serverOrder {
  
  return $OrderCopyWith<$Res>(_self.serverOrder, (value) {
    return _then(_self.copyWith(serverOrder: value));
  });
}
}

// dart format on
