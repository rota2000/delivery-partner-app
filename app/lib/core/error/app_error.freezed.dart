// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppError {

 String get message; Object? get cause; StackTrace? get stackTrace;
/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppErrorCopyWith<AppError> get copyWith => _$AppErrorCopyWithImpl<AppError>(this as AppError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppError&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.cause, _this.cause)&&(identical(other.stackTrace, _this.stackTrace) || other.stackTrace == _this.stackTrace));
}


@override
int get hashCode {
  final _this = this as AppError;
  return Object.hash(runtimeType,_this.message,const DeepCollectionEquality().hash(_this.cause),_this.stackTrace);
}

@override
String toString() {
  final _this = this as AppError;
  return 'AppError(message: ${_this.message}, cause: ${_this.cause}, stackTrace: ${_this.stackTrace})';
}


}

/// @nodoc
abstract mixin class $AppErrorCopyWith<$Res>  {
  factory $AppErrorCopyWith(AppError value, $Res Function(AppError) _then) = _$AppErrorCopyWithImpl;
@useResult
$Res call({
 String message, Object? cause, StackTrace? stackTrace
});




}
/// @nodoc
class _$AppErrorCopyWithImpl<$Res>
    implements $AppErrorCopyWith<$Res> {
  _$AppErrorCopyWithImpl(this._self, this._then);

  final AppError _self;
  final $Res Function(AppError) _then;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? cause = freezed,Object? stackTrace = freezed,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cause: freezed == cause ? _self.cause : cause ,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppError].
extension AppErrorPatterns on AppError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkError value)?  network,TResult Function( ServerError value)?  server,TResult Function( RateLimitError value)?  rateLimit,TResult Function( ConflictError value)?  conflict,TResult Function( UnknownError value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkError() when network != null:
return network(_that);case ServerError() when server != null:
return server(_that);case RateLimitError() when rateLimit != null:
return rateLimit(_that);case ConflictError() when conflict != null:
return conflict(_that);case UnknownError() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkError value)  network,required TResult Function( ServerError value)  server,required TResult Function( RateLimitError value)  rateLimit,required TResult Function( ConflictError value)  conflict,required TResult Function( UnknownError value)  unknown,}){
final _that = this;
switch (_that) {
case NetworkError():
return network(_that);case ServerError():
return server(_that);case RateLimitError():
return rateLimit(_that);case ConflictError():
return conflict(_that);case UnknownError():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkError value)?  network,TResult? Function( ServerError value)?  server,TResult? Function( RateLimitError value)?  rateLimit,TResult? Function( ConflictError value)?  conflict,TResult? Function( UnknownError value)?  unknown,}){
final _that = this;
switch (_that) {
case NetworkError() when network != null:
return network(_that);case ServerError() when server != null:
return server(_that);case RateLimitError() when rateLimit != null:
return rateLimit(_that);case ConflictError() when conflict != null:
return conflict(_that);case UnknownError() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message,  Object? cause,  StackTrace? stackTrace)?  network,TResult Function( int statusCode,  String message,  Object? cause,  StackTrace? stackTrace)?  server,TResult Function( Duration? retryAfter,  String message,  Object? cause,  StackTrace? stackTrace)?  rateLimit,TResult Function( String message,  Map<String, dynamic>? serverPayload,  Object? cause,  StackTrace? stackTrace)?  conflict,TResult Function( String message,  Object? cause,  StackTrace? stackTrace)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkError() when network != null:
return network(_that.message,_that.cause,_that.stackTrace);case ServerError() when server != null:
return server(_that.statusCode,_that.message,_that.cause,_that.stackTrace);case RateLimitError() when rateLimit != null:
return rateLimit(_that.retryAfter,_that.message,_that.cause,_that.stackTrace);case ConflictError() when conflict != null:
return conflict(_that.message,_that.serverPayload,_that.cause,_that.stackTrace);case UnknownError() when unknown != null:
return unknown(_that.message,_that.cause,_that.stackTrace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message,  Object? cause,  StackTrace? stackTrace)  network,required TResult Function( int statusCode,  String message,  Object? cause,  StackTrace? stackTrace)  server,required TResult Function( Duration? retryAfter,  String message,  Object? cause,  StackTrace? stackTrace)  rateLimit,required TResult Function( String message,  Map<String, dynamic>? serverPayload,  Object? cause,  StackTrace? stackTrace)  conflict,required TResult Function( String message,  Object? cause,  StackTrace? stackTrace)  unknown,}) {final _that = this;
switch (_that) {
case NetworkError():
return network(_that.message,_that.cause,_that.stackTrace);case ServerError():
return server(_that.statusCode,_that.message,_that.cause,_that.stackTrace);case RateLimitError():
return rateLimit(_that.retryAfter,_that.message,_that.cause,_that.stackTrace);case ConflictError():
return conflict(_that.message,_that.serverPayload,_that.cause,_that.stackTrace);case UnknownError():
return unknown(_that.message,_that.cause,_that.stackTrace);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message,  Object? cause,  StackTrace? stackTrace)?  network,TResult? Function( int statusCode,  String message,  Object? cause,  StackTrace? stackTrace)?  server,TResult? Function( Duration? retryAfter,  String message,  Object? cause,  StackTrace? stackTrace)?  rateLimit,TResult? Function( String message,  Map<String, dynamic>? serverPayload,  Object? cause,  StackTrace? stackTrace)?  conflict,TResult? Function( String message,  Object? cause,  StackTrace? stackTrace)?  unknown,}) {final _that = this;
switch (_that) {
case NetworkError() when network != null:
return network(_that.message,_that.cause,_that.stackTrace);case ServerError() when server != null:
return server(_that.statusCode,_that.message,_that.cause,_that.stackTrace);case RateLimitError() when rateLimit != null:
return rateLimit(_that.retryAfter,_that.message,_that.cause,_that.stackTrace);case ConflictError() when conflict != null:
return conflict(_that.message,_that.serverPayload,_that.cause,_that.stackTrace);case UnknownError() when unknown != null:
return unknown(_that.message,_that.cause,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class NetworkError extends AppError {
  const NetworkError({this.message = 'No internet connection.', this.cause, this.stackTrace}): super._();
  

@override@JsonKey() final  String message;
@override final  Object? cause;
@override final  StackTrace? stackTrace;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkErrorCopyWith<NetworkError> get copyWith => _$NetworkErrorCopyWithImpl<NetworkError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkError&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.cause, cause)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,const DeepCollectionEquality().hash(cause),stackTrace);
}

@override
String toString() {
    return 'AppError.network(message: $message, cause: $cause, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $NetworkErrorCopyWith<$Res> implements $AppErrorCopyWith<$Res> {
  factory $NetworkErrorCopyWith(NetworkError value, $Res Function(NetworkError) _then) = _$NetworkErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, Object? cause, StackTrace? stackTrace
});




}
/// @nodoc
class _$NetworkErrorCopyWithImpl<$Res>
    implements $NetworkErrorCopyWith<$Res> {
  _$NetworkErrorCopyWithImpl(this._self, this._then);

  final NetworkError _self;
  final $Res Function(NetworkError) _then;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? cause = freezed,Object? stackTrace = freezed,}) {
  return _then(NetworkError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cause: freezed == cause ? _self.cause : cause ,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class ServerError extends AppError {
  const ServerError({required this.statusCode, this.message = 'Server temporarily unavailable.', this.cause, this.stackTrace}): super._();
  

 final  int statusCode;
@override@JsonKey() final  String message;
@override final  Object? cause;
@override final  StackTrace? stackTrace;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerErrorCopyWith<ServerError> get copyWith => _$ServerErrorCopyWithImpl<ServerError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerError&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.cause, cause)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,message,const DeepCollectionEquality().hash(cause),stackTrace);
}

@override
String toString() {
    return 'AppError.server(statusCode: $statusCode, message: $message, cause: $cause, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $ServerErrorCopyWith<$Res> implements $AppErrorCopyWith<$Res> {
  factory $ServerErrorCopyWith(ServerError value, $Res Function(ServerError) _then) = _$ServerErrorCopyWithImpl;
@override @useResult
$Res call({
 int statusCode, String message, Object? cause, StackTrace? stackTrace
});




}
/// @nodoc
class _$ServerErrorCopyWithImpl<$Res>
    implements $ServerErrorCopyWith<$Res> {
  _$ServerErrorCopyWithImpl(this._self, this._then);

  final ServerError _self;
  final $Res Function(ServerError) _then;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? message = null,Object? cause = freezed,Object? stackTrace = freezed,}) {
  return _then(ServerError(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cause: freezed == cause ? _self.cause : cause ,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class RateLimitError extends AppError {
  const RateLimitError({this.retryAfter, this.message = 'Too many requests. Waiting before retry.', this.cause, this.stackTrace}): super._();
  

 final  Duration? retryAfter;
@override@JsonKey() final  String message;
@override final  Object? cause;
@override final  StackTrace? stackTrace;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RateLimitErrorCopyWith<RateLimitError> get copyWith => _$RateLimitErrorCopyWithImpl<RateLimitError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RateLimitError&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.cause, cause)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,retryAfter,message,const DeepCollectionEquality().hash(cause),stackTrace);
}

@override
String toString() {
    return 'AppError.rateLimit(retryAfter: $retryAfter, message: $message, cause: $cause, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $RateLimitErrorCopyWith<$Res> implements $AppErrorCopyWith<$Res> {
  factory $RateLimitErrorCopyWith(RateLimitError value, $Res Function(RateLimitError) _then) = _$RateLimitErrorCopyWithImpl;
@override @useResult
$Res call({
 Duration? retryAfter, String message, Object? cause, StackTrace? stackTrace
});




}
/// @nodoc
class _$RateLimitErrorCopyWithImpl<$Res>
    implements $RateLimitErrorCopyWith<$Res> {
  _$RateLimitErrorCopyWithImpl(this._self, this._then);

  final RateLimitError _self;
  final $Res Function(RateLimitError) _then;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? retryAfter = freezed,Object? message = null,Object? cause = freezed,Object? stackTrace = freezed,}) {
  return _then(RateLimitError(
retryAfter: freezed == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as Duration?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cause: freezed == cause ? _self.cause : cause ,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class ConflictError extends AppError {
  const ConflictError({required this.message,  Map<String, dynamic>? serverPayload, this.cause, this.stackTrace}): _serverPayload = serverPayload,super._();
  

@override final  String message;
 final  Map<String, dynamic>? _serverPayload;
 Map<String, dynamic>? get serverPayload {
  final value = _serverPayload;
  if (value == null) return null;
  if (_serverPayload is EqualUnmodifiableMapView) return _serverPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  Object? cause;
@override final  StackTrace? stackTrace;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictErrorCopyWith<ConflictError> get copyWith => _$ConflictErrorCopyWithImpl<ConflictError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConflictError&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.serverPayload, _serverPayload)&&const DeepCollectionEquality().equals(other.cause, cause)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_serverPayload),const DeepCollectionEquality().hash(cause),stackTrace);
}

@override
String toString() {
    return 'AppError.conflict(message: $message, serverPayload: $serverPayload, cause: $cause, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $ConflictErrorCopyWith<$Res> implements $AppErrorCopyWith<$Res> {
  factory $ConflictErrorCopyWith(ConflictError value, $Res Function(ConflictError) _then) = _$ConflictErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, Map<String, dynamic>? serverPayload, Object? cause, StackTrace? stackTrace
});




}
/// @nodoc
class _$ConflictErrorCopyWithImpl<$Res>
    implements $ConflictErrorCopyWith<$Res> {
  _$ConflictErrorCopyWithImpl(this._self, this._then);

  final ConflictError _self;
  final $Res Function(ConflictError) _then;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? serverPayload = freezed,Object? cause = freezed,Object? stackTrace = freezed,}) {
  return _then(ConflictError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,serverPayload: freezed == serverPayload ? _self._serverPayload : serverPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,cause: freezed == cause ? _self.cause : cause ,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

/// @nodoc


class UnknownError extends AppError {
  const UnknownError({this.message = 'Something went wrong. Please try again.', this.cause, this.stackTrace}): super._();
  

@override@JsonKey() final  String message;
@override final  Object? cause;
@override final  StackTrace? stackTrace;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnknownErrorCopyWith<UnknownError> get copyWith => _$UnknownErrorCopyWithImpl<UnknownError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownError&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.cause, cause)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,const DeepCollectionEquality().hash(cause),stackTrace);
}

@override
String toString() {
    return 'AppError.unknown(message: $message, cause: $cause, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $UnknownErrorCopyWith<$Res> implements $AppErrorCopyWith<$Res> {
  factory $UnknownErrorCopyWith(UnknownError value, $Res Function(UnknownError) _then) = _$UnknownErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, Object? cause, StackTrace? stackTrace
});




}
/// @nodoc
class _$UnknownErrorCopyWithImpl<$Res>
    implements $UnknownErrorCopyWith<$Res> {
  _$UnknownErrorCopyWithImpl(this._self, this._then);

  final UnknownError _self;
  final $Res Function(UnknownError) _then;

/// Create a copy of AppError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? cause = freezed,Object? stackTrace = freezed,}) {
  return _then(UnknownError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cause: freezed == cause ? _self.cause : cause ,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,
  ));
}


}

// dart format on
