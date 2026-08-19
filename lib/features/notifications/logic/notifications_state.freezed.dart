// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState()';
}


}

/// @nodoc
class $NotificationsStateCopyWith<$Res>  {
$NotificationsStateCopyWith(NotificationsState _, $Res Function(NotificationsState) __);
}


/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _GetNotificationsLoading value)?  getNotificationsLoading,TResult Function( _GetNotificationsSuccess value)?  getNotificationsSuccess,TResult Function( _GetNotificationsError value)?  getNotificationsError,TResult Function( _DeleteNotificationLoading value)?  deleteNotificationLoading,TResult Function( _DeleteNotificationSuccess value)?  deleteNotificationSuccess,TResult Function( _DeleteNotificationError value)?  deleteNotificationError,TResult Function( _MarkAsReadLoading value)?  markAsReadLoading,TResult Function( _MarkAsReadSuccess value)?  markAsReadSuccess,TResult Function( _MarkAsReadError value)?  markAsReadError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GetNotificationsLoading() when getNotificationsLoading != null:
return getNotificationsLoading(_that);case _GetNotificationsSuccess() when getNotificationsSuccess != null:
return getNotificationsSuccess(_that);case _GetNotificationsError() when getNotificationsError != null:
return getNotificationsError(_that);case _DeleteNotificationLoading() when deleteNotificationLoading != null:
return deleteNotificationLoading(_that);case _DeleteNotificationSuccess() when deleteNotificationSuccess != null:
return deleteNotificationSuccess(_that);case _DeleteNotificationError() when deleteNotificationError != null:
return deleteNotificationError(_that);case _MarkAsReadLoading() when markAsReadLoading != null:
return markAsReadLoading(_that);case _MarkAsReadSuccess() when markAsReadSuccess != null:
return markAsReadSuccess(_that);case _MarkAsReadError() when markAsReadError != null:
return markAsReadError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _GetNotificationsLoading value)  getNotificationsLoading,required TResult Function( _GetNotificationsSuccess value)  getNotificationsSuccess,required TResult Function( _GetNotificationsError value)  getNotificationsError,required TResult Function( _DeleteNotificationLoading value)  deleteNotificationLoading,required TResult Function( _DeleteNotificationSuccess value)  deleteNotificationSuccess,required TResult Function( _DeleteNotificationError value)  deleteNotificationError,required TResult Function( _MarkAsReadLoading value)  markAsReadLoading,required TResult Function( _MarkAsReadSuccess value)  markAsReadSuccess,required TResult Function( _MarkAsReadError value)  markAsReadError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _GetNotificationsLoading():
return getNotificationsLoading(_that);case _GetNotificationsSuccess():
return getNotificationsSuccess(_that);case _GetNotificationsError():
return getNotificationsError(_that);case _DeleteNotificationLoading():
return deleteNotificationLoading(_that);case _DeleteNotificationSuccess():
return deleteNotificationSuccess(_that);case _DeleteNotificationError():
return deleteNotificationError(_that);case _MarkAsReadLoading():
return markAsReadLoading(_that);case _MarkAsReadSuccess():
return markAsReadSuccess(_that);case _MarkAsReadError():
return markAsReadError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _GetNotificationsLoading value)?  getNotificationsLoading,TResult? Function( _GetNotificationsSuccess value)?  getNotificationsSuccess,TResult? Function( _GetNotificationsError value)?  getNotificationsError,TResult? Function( _DeleteNotificationLoading value)?  deleteNotificationLoading,TResult? Function( _DeleteNotificationSuccess value)?  deleteNotificationSuccess,TResult? Function( _DeleteNotificationError value)?  deleteNotificationError,TResult? Function( _MarkAsReadLoading value)?  markAsReadLoading,TResult? Function( _MarkAsReadSuccess value)?  markAsReadSuccess,TResult? Function( _MarkAsReadError value)?  markAsReadError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GetNotificationsLoading() when getNotificationsLoading != null:
return getNotificationsLoading(_that);case _GetNotificationsSuccess() when getNotificationsSuccess != null:
return getNotificationsSuccess(_that);case _GetNotificationsError() when getNotificationsError != null:
return getNotificationsError(_that);case _DeleteNotificationLoading() when deleteNotificationLoading != null:
return deleteNotificationLoading(_that);case _DeleteNotificationSuccess() when deleteNotificationSuccess != null:
return deleteNotificationSuccess(_that);case _DeleteNotificationError() when deleteNotificationError != null:
return deleteNotificationError(_that);case _MarkAsReadLoading() when markAsReadLoading != null:
return markAsReadLoading(_that);case _MarkAsReadSuccess() when markAsReadSuccess != null:
return markAsReadSuccess(_that);case _MarkAsReadError() when markAsReadError != null:
return markAsReadError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  getNotificationsLoading,TResult Function( List<NotificationItem> notifications)?  getNotificationsSuccess,TResult Function( String message)?  getNotificationsError,TResult Function()?  deleteNotificationLoading,TResult Function( String message)?  deleteNotificationSuccess,TResult Function( String message)?  deleteNotificationError,TResult Function()?  markAsReadLoading,TResult Function( String message)?  markAsReadSuccess,TResult Function( String message)?  markAsReadError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GetNotificationsLoading() when getNotificationsLoading != null:
return getNotificationsLoading();case _GetNotificationsSuccess() when getNotificationsSuccess != null:
return getNotificationsSuccess(_that.notifications);case _GetNotificationsError() when getNotificationsError != null:
return getNotificationsError(_that.message);case _DeleteNotificationLoading() when deleteNotificationLoading != null:
return deleteNotificationLoading();case _DeleteNotificationSuccess() when deleteNotificationSuccess != null:
return deleteNotificationSuccess(_that.message);case _DeleteNotificationError() when deleteNotificationError != null:
return deleteNotificationError(_that.message);case _MarkAsReadLoading() when markAsReadLoading != null:
return markAsReadLoading();case _MarkAsReadSuccess() when markAsReadSuccess != null:
return markAsReadSuccess(_that.message);case _MarkAsReadError() when markAsReadError != null:
return markAsReadError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  getNotificationsLoading,required TResult Function( List<NotificationItem> notifications)  getNotificationsSuccess,required TResult Function( String message)  getNotificationsError,required TResult Function()  deleteNotificationLoading,required TResult Function( String message)  deleteNotificationSuccess,required TResult Function( String message)  deleteNotificationError,required TResult Function()  markAsReadLoading,required TResult Function( String message)  markAsReadSuccess,required TResult Function( String message)  markAsReadError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _GetNotificationsLoading():
return getNotificationsLoading();case _GetNotificationsSuccess():
return getNotificationsSuccess(_that.notifications);case _GetNotificationsError():
return getNotificationsError(_that.message);case _DeleteNotificationLoading():
return deleteNotificationLoading();case _DeleteNotificationSuccess():
return deleteNotificationSuccess(_that.message);case _DeleteNotificationError():
return deleteNotificationError(_that.message);case _MarkAsReadLoading():
return markAsReadLoading();case _MarkAsReadSuccess():
return markAsReadSuccess(_that.message);case _MarkAsReadError():
return markAsReadError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  getNotificationsLoading,TResult? Function( List<NotificationItem> notifications)?  getNotificationsSuccess,TResult? Function( String message)?  getNotificationsError,TResult? Function()?  deleteNotificationLoading,TResult? Function( String message)?  deleteNotificationSuccess,TResult? Function( String message)?  deleteNotificationError,TResult? Function()?  markAsReadLoading,TResult? Function( String message)?  markAsReadSuccess,TResult? Function( String message)?  markAsReadError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GetNotificationsLoading() when getNotificationsLoading != null:
return getNotificationsLoading();case _GetNotificationsSuccess() when getNotificationsSuccess != null:
return getNotificationsSuccess(_that.notifications);case _GetNotificationsError() when getNotificationsError != null:
return getNotificationsError(_that.message);case _DeleteNotificationLoading() when deleteNotificationLoading != null:
return deleteNotificationLoading();case _DeleteNotificationSuccess() when deleteNotificationSuccess != null:
return deleteNotificationSuccess(_that.message);case _DeleteNotificationError() when deleteNotificationError != null:
return deleteNotificationError(_that.message);case _MarkAsReadLoading() when markAsReadLoading != null:
return markAsReadLoading();case _MarkAsReadSuccess() when markAsReadSuccess != null:
return markAsReadSuccess(_that.message);case _MarkAsReadError() when markAsReadError != null:
return markAsReadError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NotificationsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState.initial()';
}


}




/// @nodoc


class _GetNotificationsLoading implements NotificationsState {
  const _GetNotificationsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetNotificationsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState.getNotificationsLoading()';
}


}




/// @nodoc


class _GetNotificationsSuccess implements NotificationsState {
  const _GetNotificationsSuccess(final  List<NotificationItem> notifications): _notifications = notifications;
  

 final  List<NotificationItem> _notifications;
 List<NotificationItem> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}


/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetNotificationsSuccessCopyWith<_GetNotificationsSuccess> get copyWith => __$GetNotificationsSuccessCopyWithImpl<_GetNotificationsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetNotificationsSuccess&&const DeepCollectionEquality().equals(other._notifications, _notifications));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notifications));

@override
String toString() {
  return 'NotificationsState.getNotificationsSuccess(notifications: $notifications)';
}


}

/// @nodoc
abstract mixin class _$GetNotificationsSuccessCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$GetNotificationsSuccessCopyWith(_GetNotificationsSuccess value, $Res Function(_GetNotificationsSuccess) _then) = __$GetNotificationsSuccessCopyWithImpl;
@useResult
$Res call({
 List<NotificationItem> notifications
});




}
/// @nodoc
class __$GetNotificationsSuccessCopyWithImpl<$Res>
    implements _$GetNotificationsSuccessCopyWith<$Res> {
  __$GetNotificationsSuccessCopyWithImpl(this._self, this._then);

  final _GetNotificationsSuccess _self;
  final $Res Function(_GetNotificationsSuccess) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notifications = null,}) {
  return _then(_GetNotificationsSuccess(
null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationItem>,
  ));
}


}

/// @nodoc


class _GetNotificationsError implements NotificationsState {
  const _GetNotificationsError(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetNotificationsErrorCopyWith<_GetNotificationsError> get copyWith => __$GetNotificationsErrorCopyWithImpl<_GetNotificationsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetNotificationsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationsState.getNotificationsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetNotificationsErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$GetNotificationsErrorCopyWith(_GetNotificationsError value, $Res Function(_GetNotificationsError) _then) = __$GetNotificationsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetNotificationsErrorCopyWithImpl<$Res>
    implements _$GetNotificationsErrorCopyWith<$Res> {
  __$GetNotificationsErrorCopyWithImpl(this._self, this._then);

  final _GetNotificationsError _self;
  final $Res Function(_GetNotificationsError) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetNotificationsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteNotificationLoading implements NotificationsState {
  const _DeleteNotificationLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteNotificationLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState.deleteNotificationLoading()';
}


}




/// @nodoc


class _DeleteNotificationSuccess implements NotificationsState {
  const _DeleteNotificationSuccess(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteNotificationSuccessCopyWith<_DeleteNotificationSuccess> get copyWith => __$DeleteNotificationSuccessCopyWithImpl<_DeleteNotificationSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteNotificationSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationsState.deleteNotificationSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DeleteNotificationSuccessCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$DeleteNotificationSuccessCopyWith(_DeleteNotificationSuccess value, $Res Function(_DeleteNotificationSuccess) _then) = __$DeleteNotificationSuccessCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DeleteNotificationSuccessCopyWithImpl<$Res>
    implements _$DeleteNotificationSuccessCopyWith<$Res> {
  __$DeleteNotificationSuccessCopyWithImpl(this._self, this._then);

  final _DeleteNotificationSuccess _self;
  final $Res Function(_DeleteNotificationSuccess) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DeleteNotificationSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteNotificationError implements NotificationsState {
  const _DeleteNotificationError(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteNotificationErrorCopyWith<_DeleteNotificationError> get copyWith => __$DeleteNotificationErrorCopyWithImpl<_DeleteNotificationError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteNotificationError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationsState.deleteNotificationError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DeleteNotificationErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$DeleteNotificationErrorCopyWith(_DeleteNotificationError value, $Res Function(_DeleteNotificationError) _then) = __$DeleteNotificationErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DeleteNotificationErrorCopyWithImpl<$Res>
    implements _$DeleteNotificationErrorCopyWith<$Res> {
  __$DeleteNotificationErrorCopyWithImpl(this._self, this._then);

  final _DeleteNotificationError _self;
  final $Res Function(_DeleteNotificationError) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DeleteNotificationError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkAsReadLoading implements NotificationsState {
  const _MarkAsReadLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAsReadLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsState.markAsReadLoading()';
}


}




/// @nodoc


class _MarkAsReadSuccess implements NotificationsState {
  const _MarkAsReadSuccess(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAsReadSuccessCopyWith<_MarkAsReadSuccess> get copyWith => __$MarkAsReadSuccessCopyWithImpl<_MarkAsReadSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAsReadSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationsState.markAsReadSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class _$MarkAsReadSuccessCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$MarkAsReadSuccessCopyWith(_MarkAsReadSuccess value, $Res Function(_MarkAsReadSuccess) _then) = __$MarkAsReadSuccessCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$MarkAsReadSuccessCopyWithImpl<$Res>
    implements _$MarkAsReadSuccessCopyWith<$Res> {
  __$MarkAsReadSuccessCopyWithImpl(this._self, this._then);

  final _MarkAsReadSuccess _self;
  final $Res Function(_MarkAsReadSuccess) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_MarkAsReadSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkAsReadError implements NotificationsState {
  const _MarkAsReadError(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAsReadErrorCopyWith<_MarkAsReadError> get copyWith => __$MarkAsReadErrorCopyWithImpl<_MarkAsReadError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAsReadError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationsState.markAsReadError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$MarkAsReadErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$MarkAsReadErrorCopyWith(_MarkAsReadError value, $Res Function(_MarkAsReadError) _then) = __$MarkAsReadErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$MarkAsReadErrorCopyWithImpl<$Res>
    implements _$MarkAsReadErrorCopyWith<$Res> {
  __$MarkAsReadErrorCopyWithImpl(this._self, this._then);

  final _MarkAsReadError _self;
  final $Res Function(_MarkAsReadError) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_MarkAsReadError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
