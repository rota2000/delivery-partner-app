// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConflictNotice {

 int get id; String get orderId; String get message;
/// Create a copy of ConflictNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictNoticeCopyWith<ConflictNotice> get copyWith => _$ConflictNoticeCopyWithImpl<ConflictNotice>(this as ConflictNotice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConflictNotice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConflictNotice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as ConflictNotice;
  return Object.hash(runtimeType,_this.id,_this.orderId,_this.message);
}

@override
String toString() {
  final _this = this as ConflictNotice;
  return 'ConflictNotice(id: ${_this.id}, orderId: ${_this.orderId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $ConflictNoticeCopyWith<$Res>  {
  factory $ConflictNoticeCopyWith(ConflictNotice value, $Res Function(ConflictNotice) _then) = _$ConflictNoticeCopyWithImpl;
@useResult
$Res call({
 int id, String orderId, String message
});




}
/// @nodoc
class _$ConflictNoticeCopyWithImpl<$Res>
    implements $ConflictNoticeCopyWith<$Res> {
  _$ConflictNoticeCopyWithImpl(this._self, this._then);

  final ConflictNotice _self;
  final $Res Function(ConflictNotice) _then;

/// Create a copy of ConflictNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orderId = null,Object? message = null,}) {
  return _then(ConflictNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConflictNotice].
extension ConflictNoticePatterns on ConflictNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConflictNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConflictNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConflictNotice value)  $default,){
final _that = this;
switch (_that) {
case _ConflictNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConflictNotice value)?  $default,){
final _that = this;
switch (_that) {
case _ConflictNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String orderId,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConflictNotice() when $default != null:
return $default(_that.id,_that.orderId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String orderId,  String message)  $default,) {final _that = this;
switch (_that) {
case _ConflictNotice():
return $default(_that.id,_that.orderId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String orderId,  String message)?  $default,) {final _that = this;
switch (_that) {
case _ConflictNotice() when $default != null:
return $default(_that.id,_that.orderId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ConflictNotice implements ConflictNotice {
  const _ConflictNotice({required this.id, required this.orderId, required this.message});
  

@override final  int id;
@override final  String orderId;
@override final  String message;

/// Create a copy of ConflictNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConflictNoticeCopyWith<_ConflictNotice> get copyWith => __$ConflictNoticeCopyWithImpl<_ConflictNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConflictNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,orderId,message);
}

@override
String toString() {
    return 'ConflictNotice(id: $id, orderId: $orderId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ConflictNoticeCopyWith<$Res> implements $ConflictNoticeCopyWith<$Res> {
  factory _$ConflictNoticeCopyWith(_ConflictNotice value, $Res Function(_ConflictNotice) _then) = __$ConflictNoticeCopyWithImpl;
@override @useResult
$Res call({
 int id, String orderId, String message
});




}
/// @nodoc
class __$ConflictNoticeCopyWithImpl<$Res>
    implements _$ConflictNoticeCopyWith<$Res> {
  __$ConflictNoticeCopyWithImpl(this._self, this._then);

  final _ConflictNotice _self;
  final $Res Function(_ConflictNotice) _then;

/// Create a copy of ConflictNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orderId = null,Object? message = null,}) {
  return _then(_ConflictNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$OrderTileViewModel {

 Order get order; OrderStatus get effectiveStatus; int get pendingCount;
/// Create a copy of OrderTileViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTileViewModelCopyWith<OrderTileViewModel> get copyWith => _$OrderTileViewModelCopyWithImpl<OrderTileViewModel>(this as OrderTileViewModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderTileViewModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTileViewModel&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.effectiveStatus, _this.effectiveStatus) || other.effectiveStatus == _this.effectiveStatus)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount));
}


@override
int get hashCode {
  final _this = this as OrderTileViewModel;
  return Object.hash(runtimeType,_this.order,_this.effectiveStatus,_this.pendingCount);
}

@override
String toString() {
  final _this = this as OrderTileViewModel;
  return 'OrderTileViewModel(order: ${_this.order}, effectiveStatus: ${_this.effectiveStatus}, pendingCount: ${_this.pendingCount})';
}


}

/// @nodoc
abstract mixin class $OrderTileViewModelCopyWith<$Res>  {
  factory $OrderTileViewModelCopyWith(OrderTileViewModel value, $Res Function(OrderTileViewModel) _then) = _$OrderTileViewModelCopyWithImpl;
@useResult
$Res call({
 Order order, OrderStatus effectiveStatus, int pendingCount
});


$OrderCopyWith<$Res> get order;

}
/// @nodoc
class _$OrderTileViewModelCopyWithImpl<$Res>
    implements $OrderTileViewModelCopyWith<$Res> {
  _$OrderTileViewModelCopyWithImpl(this._self, this._then);

  final OrderTileViewModel _self;
  final $Res Function(OrderTileViewModel) _then;

/// Create a copy of OrderTileViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? order = null,Object? effectiveStatus = null,Object? pendingCount = null,}) {
  return _then(OrderTileViewModel(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,effectiveStatus: null == effectiveStatus ? _self.effectiveStatus : effectiveStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of OrderTileViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res> get order {
  
  return $OrderCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderTileViewModel].
extension OrderTileViewModelPatterns on OrderTileViewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderTileViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderTileViewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderTileViewModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderTileViewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderTileViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderTileViewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Order order,  OrderStatus effectiveStatus,  int pendingCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderTileViewModel() when $default != null:
return $default(_that.order,_that.effectiveStatus,_that.pendingCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Order order,  OrderStatus effectiveStatus,  int pendingCount)  $default,) {final _that = this;
switch (_that) {
case _OrderTileViewModel():
return $default(_that.order,_that.effectiveStatus,_that.pendingCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Order order,  OrderStatus effectiveStatus,  int pendingCount)?  $default,) {final _that = this;
switch (_that) {
case _OrderTileViewModel() when $default != null:
return $default(_that.order,_that.effectiveStatus,_that.pendingCount);case _:
  return null;

}
}

}

/// @nodoc


class _OrderTileViewModel extends OrderTileViewModel {
  const _OrderTileViewModel({required this.order, required this.effectiveStatus, required this.pendingCount}): super._();
  

@override final  Order order;
@override final  OrderStatus effectiveStatus;
@override final  int pendingCount;

/// Create a copy of OrderTileViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTileViewModelCopyWith<_OrderTileViewModel> get copyWith => __$OrderTileViewModelCopyWithImpl<_OrderTileViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTileViewModel&&(identical(other.order, order) || other.order == order)&&(identical(other.effectiveStatus, effectiveStatus) || other.effectiveStatus == effectiveStatus)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order,effectiveStatus,pendingCount);
}

@override
String toString() {
    return 'OrderTileViewModel(order: $order, effectiveStatus: $effectiveStatus, pendingCount: $pendingCount)';
}


}

/// @nodoc
abstract mixin class _$OrderTileViewModelCopyWith<$Res> implements $OrderTileViewModelCopyWith<$Res> {
  factory _$OrderTileViewModelCopyWith(_OrderTileViewModel value, $Res Function(_OrderTileViewModel) _then) = __$OrderTileViewModelCopyWithImpl;
@override @useResult
$Res call({
 Order order, OrderStatus effectiveStatus, int pendingCount
});


@override $OrderCopyWith<$Res> get order;

}
/// @nodoc
class __$OrderTileViewModelCopyWithImpl<$Res>
    implements _$OrderTileViewModelCopyWith<$Res> {
  __$OrderTileViewModelCopyWithImpl(this._self, this._then);

  final _OrderTileViewModel _self;
  final $Res Function(_OrderTileViewModel) _then;

/// Create a copy of OrderTileViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? order = null,Object? effectiveStatus = null,Object? pendingCount = null,}) {
  return _then(_OrderTileViewModel(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,effectiveStatus: null == effectiveStatus ? _self.effectiveStatus : effectiveStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of OrderTileViewModel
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
mixin _$OrdersState {

 bool get hasLoadedOnce; List<String> get orderIds; Map<String, Order> get ordersById; int get totalOrders; DateTime? get lastSyncedAt;@JsonKey(includeFromJson: false, includeToJson: false) Map<String, List<PendingUpdate>> get pendingByOrder;@JsonKey(includeFromJson: false, includeToJson: false) int get pendingCount;@JsonKey(includeFromJson: false, includeToJson: false) String? get nextCursor;@JsonKey(includeFromJson: false, includeToJson: false) bool get isRefreshing;@JsonKey(includeFromJson: false, includeToJson: false) bool get isLoadingMore;@JsonKey(includeFromJson: false, includeToJson: false) bool get isSyncingQueue;@JsonKey(includeFromJson: false, includeToJson: false) bool get isOffline;@JsonKey(includeFromJson: false, includeToJson: false) String? get errorMessage;@JsonKey(includeFromJson: false, includeToJson: false) String? get loadMoreError;@JsonKey(includeFromJson: false, includeToJson: false) String? get syncErrorMessage;@JsonKey(includeFromJson: false, includeToJson: false) ConflictNotice? get conflictNotice;
/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersStateCopyWith<OrdersState> get copyWith => _$OrdersStateCopyWithImpl<OrdersState>(this as OrdersState, _$identity);

  /// Serializes this OrdersState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdersState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersState&&(identical(other.hasLoadedOnce, _this.hasLoadedOnce) || other.hasLoadedOnce == _this.hasLoadedOnce)&&const DeepCollectionEquality().equals(other.orderIds, _this.orderIds)&&const DeepCollectionEquality().equals(other.ordersById, _this.ordersById)&&(identical(other.totalOrders, _this.totalOrders) || other.totalOrders == _this.totalOrders)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt)&&const DeepCollectionEquality().equals(other.pendingByOrder, _this.pendingByOrder)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.isSyncingQueue, _this.isSyncingQueue) || other.isSyncingQueue == _this.isSyncingQueue)&&(identical(other.isOffline, _this.isOffline) || other.isOffline == _this.isOffline)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.loadMoreError, _this.loadMoreError) || other.loadMoreError == _this.loadMoreError)&&(identical(other.syncErrorMessage, _this.syncErrorMessage) || other.syncErrorMessage == _this.syncErrorMessage)&&(identical(other.conflictNotice, _this.conflictNotice) || other.conflictNotice == _this.conflictNotice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdersState;
  return Object.hash(runtimeType,_this.hasLoadedOnce,const DeepCollectionEquality().hash(_this.orderIds),const DeepCollectionEquality().hash(_this.ordersById),_this.totalOrders,_this.lastSyncedAt,const DeepCollectionEquality().hash(_this.pendingByOrder),_this.pendingCount,_this.nextCursor,_this.isRefreshing,_this.isLoadingMore,_this.isSyncingQueue,_this.isOffline,_this.errorMessage,_this.loadMoreError,_this.syncErrorMessage,_this.conflictNotice);
}

@override
String toString() {
  final _this = this as OrdersState;
  return 'OrdersState(hasLoadedOnce: ${_this.hasLoadedOnce}, orderIds: ${_this.orderIds}, ordersById: ${_this.ordersById}, totalOrders: ${_this.totalOrders}, lastSyncedAt: ${_this.lastSyncedAt}, pendingByOrder: ${_this.pendingByOrder}, pendingCount: ${_this.pendingCount}, nextCursor: ${_this.nextCursor}, isRefreshing: ${_this.isRefreshing}, isLoadingMore: ${_this.isLoadingMore}, isSyncingQueue: ${_this.isSyncingQueue}, isOffline: ${_this.isOffline}, errorMessage: ${_this.errorMessage}, loadMoreError: ${_this.loadMoreError}, syncErrorMessage: ${_this.syncErrorMessage}, conflictNotice: ${_this.conflictNotice})';
}


}

/// @nodoc
abstract mixin class $OrdersStateCopyWith<$Res>  {
  factory $OrdersStateCopyWith(OrdersState value, $Res Function(OrdersState) _then) = _$OrdersStateCopyWithImpl;
@useResult
$Res call({
 bool hasLoadedOnce, List<String> orderIds, Map<String, Order> ordersById, int totalOrders, DateTime? lastSyncedAt,@JsonKey(includeFromJson: false, includeToJson: false) Map<String, List<PendingUpdate>> pendingByOrder,@JsonKey(includeFromJson: false, includeToJson: false) int pendingCount,@JsonKey(includeFromJson: false, includeToJson: false) String? nextCursor,@JsonKey(includeFromJson: false, includeToJson: false) bool isRefreshing,@JsonKey(includeFromJson: false, includeToJson: false) bool isLoadingMore,@JsonKey(includeFromJson: false, includeToJson: false) bool isSyncingQueue,@JsonKey(includeFromJson: false, includeToJson: false) bool isOffline,@JsonKey(includeFromJson: false, includeToJson: false) String? errorMessage,@JsonKey(includeFromJson: false, includeToJson: false) String? loadMoreError,@JsonKey(includeFromJson: false, includeToJson: false) String? syncErrorMessage,@JsonKey(includeFromJson: false, includeToJson: false) ConflictNotice? conflictNotice
});


$ConflictNoticeCopyWith<$Res>? get conflictNotice;

}
/// @nodoc
class _$OrdersStateCopyWithImpl<$Res>
    implements $OrdersStateCopyWith<$Res> {
  _$OrdersStateCopyWithImpl(this._self, this._then);

  final OrdersState _self;
  final $Res Function(OrdersState) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasLoadedOnce = null,Object? orderIds = null,Object? ordersById = null,Object? totalOrders = null,Object? lastSyncedAt = freezed,Object? pendingByOrder = null,Object? pendingCount = null,Object? nextCursor = freezed,Object? isRefreshing = null,Object? isLoadingMore = null,Object? isSyncingQueue = null,Object? isOffline = null,Object? errorMessage = freezed,Object? loadMoreError = freezed,Object? syncErrorMessage = freezed,Object? conflictNotice = freezed,}) {
  return _then(OrdersState(
hasLoadedOnce: null == hasLoadedOnce ? _self.hasLoadedOnce : hasLoadedOnce // ignore: cast_nullable_to_non_nullable
as bool,orderIds: null == orderIds ? _self.orderIds : orderIds // ignore: cast_nullable_to_non_nullable
as List<String>,ordersById: null == ordersById ? _self.ordersById : ordersById // ignore: cast_nullable_to_non_nullable
as Map<String, Order>,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pendingByOrder: null == pendingByOrder ? _self.pendingByOrder : pendingByOrder // ignore: cast_nullable_to_non_nullable
as Map<String, List<PendingUpdate>>,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isSyncingQueue: null == isSyncingQueue ? _self.isSyncingQueue : isSyncingQueue // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,syncErrorMessage: freezed == syncErrorMessage ? _self.syncErrorMessage : syncErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,conflictNotice: freezed == conflictNotice ? _self.conflictNotice : conflictNotice // ignore: cast_nullable_to_non_nullable
as ConflictNotice?,
  ));
}
/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConflictNoticeCopyWith<$Res>? get conflictNotice {
    if (_self.conflictNotice == null) {
    return null;
  }

  return $ConflictNoticeCopyWith<$Res>(_self.conflictNotice!, (value) {
    return _then(_self.copyWith(conflictNotice: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrdersState].
extension OrdersStatePatterns on OrdersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersState value)  $default,){
final _that = this;
switch (_that) {
case _OrdersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersState value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool hasLoadedOnce,  List<String> orderIds,  Map<String, Order> ordersById,  int totalOrders,  DateTime? lastSyncedAt, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, List<PendingUpdate>> pendingByOrder, @JsonKey(includeFromJson: false, includeToJson: false)  int pendingCount, @JsonKey(includeFromJson: false, includeToJson: false)  String? nextCursor, @JsonKey(includeFromJson: false, includeToJson: false)  bool isRefreshing, @JsonKey(includeFromJson: false, includeToJson: false)  bool isLoadingMore, @JsonKey(includeFromJson: false, includeToJson: false)  bool isSyncingQueue, @JsonKey(includeFromJson: false, includeToJson: false)  bool isOffline, @JsonKey(includeFromJson: false, includeToJson: false)  String? errorMessage, @JsonKey(includeFromJson: false, includeToJson: false)  String? loadMoreError, @JsonKey(includeFromJson: false, includeToJson: false)  String? syncErrorMessage, @JsonKey(includeFromJson: false, includeToJson: false)  ConflictNotice? conflictNotice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
return $default(_that.hasLoadedOnce,_that.orderIds,_that.ordersById,_that.totalOrders,_that.lastSyncedAt,_that.pendingByOrder,_that.pendingCount,_that.nextCursor,_that.isRefreshing,_that.isLoadingMore,_that.isSyncingQueue,_that.isOffline,_that.errorMessage,_that.loadMoreError,_that.syncErrorMessage,_that.conflictNotice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool hasLoadedOnce,  List<String> orderIds,  Map<String, Order> ordersById,  int totalOrders,  DateTime? lastSyncedAt, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, List<PendingUpdate>> pendingByOrder, @JsonKey(includeFromJson: false, includeToJson: false)  int pendingCount, @JsonKey(includeFromJson: false, includeToJson: false)  String? nextCursor, @JsonKey(includeFromJson: false, includeToJson: false)  bool isRefreshing, @JsonKey(includeFromJson: false, includeToJson: false)  bool isLoadingMore, @JsonKey(includeFromJson: false, includeToJson: false)  bool isSyncingQueue, @JsonKey(includeFromJson: false, includeToJson: false)  bool isOffline, @JsonKey(includeFromJson: false, includeToJson: false)  String? errorMessage, @JsonKey(includeFromJson: false, includeToJson: false)  String? loadMoreError, @JsonKey(includeFromJson: false, includeToJson: false)  String? syncErrorMessage, @JsonKey(includeFromJson: false, includeToJson: false)  ConflictNotice? conflictNotice)  $default,) {final _that = this;
switch (_that) {
case _OrdersState():
return $default(_that.hasLoadedOnce,_that.orderIds,_that.ordersById,_that.totalOrders,_that.lastSyncedAt,_that.pendingByOrder,_that.pendingCount,_that.nextCursor,_that.isRefreshing,_that.isLoadingMore,_that.isSyncingQueue,_that.isOffline,_that.errorMessage,_that.loadMoreError,_that.syncErrorMessage,_that.conflictNotice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool hasLoadedOnce,  List<String> orderIds,  Map<String, Order> ordersById,  int totalOrders,  DateTime? lastSyncedAt, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, List<PendingUpdate>> pendingByOrder, @JsonKey(includeFromJson: false, includeToJson: false)  int pendingCount, @JsonKey(includeFromJson: false, includeToJson: false)  String? nextCursor, @JsonKey(includeFromJson: false, includeToJson: false)  bool isRefreshing, @JsonKey(includeFromJson: false, includeToJson: false)  bool isLoadingMore, @JsonKey(includeFromJson: false, includeToJson: false)  bool isSyncingQueue, @JsonKey(includeFromJson: false, includeToJson: false)  bool isOffline, @JsonKey(includeFromJson: false, includeToJson: false)  String? errorMessage, @JsonKey(includeFromJson: false, includeToJson: false)  String? loadMoreError, @JsonKey(includeFromJson: false, includeToJson: false)  String? syncErrorMessage, @JsonKey(includeFromJson: false, includeToJson: false)  ConflictNotice? conflictNotice)?  $default,) {final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
return $default(_that.hasLoadedOnce,_that.orderIds,_that.ordersById,_that.totalOrders,_that.lastSyncedAt,_that.pendingByOrder,_that.pendingCount,_that.nextCursor,_that.isRefreshing,_that.isLoadingMore,_that.isSyncingQueue,_that.isOffline,_that.errorMessage,_that.loadMoreError,_that.syncErrorMessage,_that.conflictNotice);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _OrdersState extends OrdersState {
  const _OrdersState({this.hasLoadedOnce = false,  List<String> orderIds = const <String>[],  Map<String, Order> ordersById = const <String, Order>{}, this.totalOrders = 0, this.lastSyncedAt, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, List<PendingUpdate>> pendingByOrder = const <String, List<PendingUpdate>>{}, @JsonKey(includeFromJson: false, includeToJson: false) this.pendingCount = 0, @JsonKey(includeFromJson: false, includeToJson: false) this.nextCursor, @JsonKey(includeFromJson: false, includeToJson: false) this.isRefreshing = false, @JsonKey(includeFromJson: false, includeToJson: false) this.isLoadingMore = false, @JsonKey(includeFromJson: false, includeToJson: false) this.isSyncingQueue = false, @JsonKey(includeFromJson: false, includeToJson: false) this.isOffline = false, @JsonKey(includeFromJson: false, includeToJson: false) this.errorMessage, @JsonKey(includeFromJson: false, includeToJson: false) this.loadMoreError, @JsonKey(includeFromJson: false, includeToJson: false) this.syncErrorMessage, @JsonKey(includeFromJson: false, includeToJson: false) this.conflictNotice}): _orderIds = orderIds,_ordersById = ordersById,_pendingByOrder = pendingByOrder,super._();
  factory _OrdersState.fromJson(Map<String, dynamic> json) => _$OrdersStateFromJson(json);

@override@JsonKey() final  bool hasLoadedOnce;
 final  List<String> _orderIds;
@override@JsonKey() List<String> get orderIds {
  if (_orderIds is EqualUnmodifiableListView) return _orderIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderIds);
}

 final  Map<String, Order> _ordersById;
@override@JsonKey() Map<String, Order> get ordersById {
  if (_ordersById is EqualUnmodifiableMapView) return _ordersById;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ordersById);
}

@override@JsonKey() final  int totalOrders;
@override final  DateTime? lastSyncedAt;
 final  Map<String, List<PendingUpdate>> _pendingByOrder;
@override@JsonKey(includeFromJson: false, includeToJson: false) Map<String, List<PendingUpdate>> get pendingByOrder {
  if (_pendingByOrder is EqualUnmodifiableMapView) return _pendingByOrder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pendingByOrder);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  int pendingCount;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? nextCursor;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  bool isRefreshing;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  bool isLoadingMore;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  bool isSyncingQueue;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  bool isOffline;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? errorMessage;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? loadMoreError;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? syncErrorMessage;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  ConflictNotice? conflictNotice;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersStateCopyWith<_OrdersState> get copyWith => __$OrdersStateCopyWithImpl<_OrdersState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdersStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersState&&(identical(other.hasLoadedOnce, hasLoadedOnce) || other.hasLoadedOnce == hasLoadedOnce)&&const DeepCollectionEquality().equals(other.orderIds, _orderIds)&&const DeepCollectionEquality().equals(other.ordersById, _ordersById)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&const DeepCollectionEquality().equals(other.pendingByOrder, _pendingByOrder)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isSyncingQueue, isSyncingQueue) || other.isSyncingQueue == isSyncingQueue)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError)&&(identical(other.syncErrorMessage, syncErrorMessage) || other.syncErrorMessage == syncErrorMessage)&&(identical(other.conflictNotice, conflictNotice) || other.conflictNotice == conflictNotice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hasLoadedOnce,const DeepCollectionEquality().hash(_orderIds),const DeepCollectionEquality().hash(_ordersById),totalOrders,lastSyncedAt,const DeepCollectionEquality().hash(_pendingByOrder),pendingCount,nextCursor,isRefreshing,isLoadingMore,isSyncingQueue,isOffline,errorMessage,loadMoreError,syncErrorMessage,conflictNotice);
}

@override
String toString() {
    return 'OrdersState(hasLoadedOnce: $hasLoadedOnce, orderIds: $orderIds, ordersById: $ordersById, totalOrders: $totalOrders, lastSyncedAt: $lastSyncedAt, pendingByOrder: $pendingByOrder, pendingCount: $pendingCount, nextCursor: $nextCursor, isRefreshing: $isRefreshing, isLoadingMore: $isLoadingMore, isSyncingQueue: $isSyncingQueue, isOffline: $isOffline, errorMessage: $errorMessage, loadMoreError: $loadMoreError, syncErrorMessage: $syncErrorMessage, conflictNotice: $conflictNotice)';
}


}

/// @nodoc
abstract mixin class _$OrdersStateCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
  factory _$OrdersStateCopyWith(_OrdersState value, $Res Function(_OrdersState) _then) = __$OrdersStateCopyWithImpl;
@override @useResult
$Res call({
 bool hasLoadedOnce, List<String> orderIds, Map<String, Order> ordersById, int totalOrders, DateTime? lastSyncedAt,@JsonKey(includeFromJson: false, includeToJson: false) Map<String, List<PendingUpdate>> pendingByOrder,@JsonKey(includeFromJson: false, includeToJson: false) int pendingCount,@JsonKey(includeFromJson: false, includeToJson: false) String? nextCursor,@JsonKey(includeFromJson: false, includeToJson: false) bool isRefreshing,@JsonKey(includeFromJson: false, includeToJson: false) bool isLoadingMore,@JsonKey(includeFromJson: false, includeToJson: false) bool isSyncingQueue,@JsonKey(includeFromJson: false, includeToJson: false) bool isOffline,@JsonKey(includeFromJson: false, includeToJson: false) String? errorMessage,@JsonKey(includeFromJson: false, includeToJson: false) String? loadMoreError,@JsonKey(includeFromJson: false, includeToJson: false) String? syncErrorMessage,@JsonKey(includeFromJson: false, includeToJson: false) ConflictNotice? conflictNotice
});


@override $ConflictNoticeCopyWith<$Res>? get conflictNotice;

}
/// @nodoc
class __$OrdersStateCopyWithImpl<$Res>
    implements _$OrdersStateCopyWith<$Res> {
  __$OrdersStateCopyWithImpl(this._self, this._then);

  final _OrdersState _self;
  final $Res Function(_OrdersState) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasLoadedOnce = null,Object? orderIds = null,Object? ordersById = null,Object? totalOrders = null,Object? lastSyncedAt = freezed,Object? pendingByOrder = null,Object? pendingCount = null,Object? nextCursor = freezed,Object? isRefreshing = null,Object? isLoadingMore = null,Object? isSyncingQueue = null,Object? isOffline = null,Object? errorMessage = freezed,Object? loadMoreError = freezed,Object? syncErrorMessage = freezed,Object? conflictNotice = freezed,}) {
  return _then(_OrdersState(
hasLoadedOnce: null == hasLoadedOnce ? _self.hasLoadedOnce : hasLoadedOnce // ignore: cast_nullable_to_non_nullable
as bool,orderIds: null == orderIds ? _self._orderIds : orderIds // ignore: cast_nullable_to_non_nullable
as List<String>,ordersById: null == ordersById ? _self._ordersById : ordersById // ignore: cast_nullable_to_non_nullable
as Map<String, Order>,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pendingByOrder: null == pendingByOrder ? _self._pendingByOrder : pendingByOrder // ignore: cast_nullable_to_non_nullable
as Map<String, List<PendingUpdate>>,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isSyncingQueue: null == isSyncingQueue ? _self.isSyncingQueue : isSyncingQueue // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,syncErrorMessage: freezed == syncErrorMessage ? _self.syncErrorMessage : syncErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,conflictNotice: freezed == conflictNotice ? _self.conflictNotice : conflictNotice // ignore: cast_nullable_to_non_nullable
as ConflictNotice?,
  ));
}

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConflictNoticeCopyWith<$Res>? get conflictNotice {
    if (_self.conflictNotice == null) {
    return null;
  }

  return $ConflictNoticeCopyWith<$Res>(_self.conflictNotice!, (value) {
    return _then(_self.copyWith(conflictNotice: value));
  });
}
}

// dart format on
