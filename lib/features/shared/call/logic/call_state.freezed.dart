// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CallState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallState()';
}


}

/// @nodoc
class $CallStateCopyWith<$Res>  {
$CallStateCopyWith(CallState _, $Res Function(CallState) __);
}


/// Adds pattern-matching-related methods to [CallState].
extension CallStatePatterns on CallState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _CallTokenLoading value)?  callTokenLoading,TResult Function( _CallTokenSuccess value)?  callTokenSuccess,TResult Function( _CallTokenError value)?  callTokenError,TResult Function( _CallChannelEvent value)?  callChannelEvent,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _CallTokenLoading() when callTokenLoading != null:
return callTokenLoading(_that);case _CallTokenSuccess() when callTokenSuccess != null:
return callTokenSuccess(_that);case _CallTokenError() when callTokenError != null:
return callTokenError(_that);case _CallChannelEvent() when callChannelEvent != null:
return callChannelEvent(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _CallTokenLoading value)  callTokenLoading,required TResult Function( _CallTokenSuccess value)  callTokenSuccess,required TResult Function( _CallTokenError value)  callTokenError,required TResult Function( _CallChannelEvent value)  callChannelEvent,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _CallTokenLoading():
return callTokenLoading(_that);case _CallTokenSuccess():
return callTokenSuccess(_that);case _CallTokenError():
return callTokenError(_that);case _CallChannelEvent():
return callChannelEvent(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _CallTokenLoading value)?  callTokenLoading,TResult? Function( _CallTokenSuccess value)?  callTokenSuccess,TResult? Function( _CallTokenError value)?  callTokenError,TResult? Function( _CallChannelEvent value)?  callChannelEvent,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _CallTokenLoading() when callTokenLoading != null:
return callTokenLoading(_that);case _CallTokenSuccess() when callTokenSuccess != null:
return callTokenSuccess(_that);case _CallTokenError() when callTokenError != null:
return callTokenError(_that);case _CallChannelEvent() when callChannelEvent != null:
return callChannelEvent(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  callTokenLoading,TResult Function( CallTokenModel token)?  callTokenSuccess,TResult Function( String message,  DateTime? joinWindowOpensAt)?  callTokenError,TResult Function( int bookingId,  String eventName,  dynamic data)?  callChannelEvent,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _CallTokenLoading() when callTokenLoading != null:
return callTokenLoading();case _CallTokenSuccess() when callTokenSuccess != null:
return callTokenSuccess(_that.token);case _CallTokenError() when callTokenError != null:
return callTokenError(_that.message,_that.joinWindowOpensAt);case _CallChannelEvent() when callChannelEvent != null:
return callChannelEvent(_that.bookingId,_that.eventName,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  callTokenLoading,required TResult Function( CallTokenModel token)  callTokenSuccess,required TResult Function( String message,  DateTime? joinWindowOpensAt)  callTokenError,required TResult Function( int bookingId,  String eventName,  dynamic data)  callChannelEvent,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _CallTokenLoading():
return callTokenLoading();case _CallTokenSuccess():
return callTokenSuccess(_that.token);case _CallTokenError():
return callTokenError(_that.message,_that.joinWindowOpensAt);case _CallChannelEvent():
return callChannelEvent(_that.bookingId,_that.eventName,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  callTokenLoading,TResult? Function( CallTokenModel token)?  callTokenSuccess,TResult? Function( String message,  DateTime? joinWindowOpensAt)?  callTokenError,TResult? Function( int bookingId,  String eventName,  dynamic data)?  callChannelEvent,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _CallTokenLoading() when callTokenLoading != null:
return callTokenLoading();case _CallTokenSuccess() when callTokenSuccess != null:
return callTokenSuccess(_that.token);case _CallTokenError() when callTokenError != null:
return callTokenError(_that.message,_that.joinWindowOpensAt);case _CallChannelEvent() when callChannelEvent != null:
return callChannelEvent(_that.bookingId,_that.eventName,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements CallState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallState.initial()';
}


}




/// @nodoc


class _CallTokenLoading implements CallState {
  const _CallTokenLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallTokenLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallState.callTokenLoading()';
}


}




/// @nodoc


class _CallTokenSuccess implements CallState {
  const _CallTokenSuccess(this.token);
  

 final  CallTokenModel token;

/// Create a copy of CallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallTokenSuccessCopyWith<_CallTokenSuccess> get copyWith => __$CallTokenSuccessCopyWithImpl<_CallTokenSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallTokenSuccess&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,token);

@override
String toString() {
  return 'CallState.callTokenSuccess(token: $token)';
}


}

/// @nodoc
abstract mixin class _$CallTokenSuccessCopyWith<$Res> implements $CallStateCopyWith<$Res> {
  factory _$CallTokenSuccessCopyWith(_CallTokenSuccess value, $Res Function(_CallTokenSuccess) _then) = __$CallTokenSuccessCopyWithImpl;
@useResult
$Res call({
 CallTokenModel token
});




}
/// @nodoc
class __$CallTokenSuccessCopyWithImpl<$Res>
    implements _$CallTokenSuccessCopyWith<$Res> {
  __$CallTokenSuccessCopyWithImpl(this._self, this._then);

  final _CallTokenSuccess _self;
  final $Res Function(_CallTokenSuccess) _then;

/// Create a copy of CallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,}) {
  return _then(_CallTokenSuccess(
null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as CallTokenModel,
  ));
}


}

/// @nodoc


class _CallTokenError implements CallState {
  const _CallTokenError(this.message, {this.joinWindowOpensAt});
  

 final  String message;
 final  DateTime? joinWindowOpensAt;

/// Create a copy of CallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallTokenErrorCopyWith<_CallTokenError> get copyWith => __$CallTokenErrorCopyWithImpl<_CallTokenError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallTokenError&&(identical(other.message, message) || other.message == message)&&(identical(other.joinWindowOpensAt, joinWindowOpensAt) || other.joinWindowOpensAt == joinWindowOpensAt));
}


@override
int get hashCode => Object.hash(runtimeType,message,joinWindowOpensAt);

@override
String toString() {
  return 'CallState.callTokenError(message: $message, joinWindowOpensAt: $joinWindowOpensAt)';
}


}

/// @nodoc
abstract mixin class _$CallTokenErrorCopyWith<$Res> implements $CallStateCopyWith<$Res> {
  factory _$CallTokenErrorCopyWith(_CallTokenError value, $Res Function(_CallTokenError) _then) = __$CallTokenErrorCopyWithImpl;
@useResult
$Res call({
 String message, DateTime? joinWindowOpensAt
});




}
/// @nodoc
class __$CallTokenErrorCopyWithImpl<$Res>
    implements _$CallTokenErrorCopyWith<$Res> {
  __$CallTokenErrorCopyWithImpl(this._self, this._then);

  final _CallTokenError _self;
  final $Res Function(_CallTokenError) _then;

/// Create a copy of CallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? joinWindowOpensAt = freezed,}) {
  return _then(_CallTokenError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,joinWindowOpensAt: freezed == joinWindowOpensAt ? _self.joinWindowOpensAt : joinWindowOpensAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class _CallChannelEvent implements CallState {
  const _CallChannelEvent(this.bookingId, this.eventName, this.data);
  

 final  int bookingId;
 final  String eventName;
 final  dynamic data;

/// Create a copy of CallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallChannelEventCopyWith<_CallChannelEvent> get copyWith => __$CallChannelEventCopyWithImpl<_CallChannelEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallChannelEvent&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,eventName,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'CallState.callChannelEvent(bookingId: $bookingId, eventName: $eventName, data: $data)';
}


}

/// @nodoc
abstract mixin class _$CallChannelEventCopyWith<$Res> implements $CallStateCopyWith<$Res> {
  factory _$CallChannelEventCopyWith(_CallChannelEvent value, $Res Function(_CallChannelEvent) _then) = __$CallChannelEventCopyWithImpl;
@useResult
$Res call({
 int bookingId, String eventName, dynamic data
});




}
/// @nodoc
class __$CallChannelEventCopyWithImpl<$Res>
    implements _$CallChannelEventCopyWith<$Res> {
  __$CallChannelEventCopyWithImpl(this._self, this._then);

  final _CallChannelEvent _self;
  final $Res Function(_CallChannelEvent) _then;

/// Create a copy of CallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? eventName = null,Object? data = freezed,}) {
  return _then(_CallChannelEvent(
null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
