// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScheduleState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduleState()';
}


}

/// @nodoc
class $ScheduleStateCopyWith<$Res>  {
$ScheduleStateCopyWith(ScheduleState _, $Res Function(ScheduleState) __);
}


/// Adds pattern-matching-related methods to [ScheduleState].
extension ScheduleStatePatterns on ScheduleState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _GetScheduleLoading value)?  getScheduleLoading,TResult Function( _GetScheduleSuccess value)?  getScheduleSuccess,TResult Function( _GetScheduleError value)?  getScheduleError,TResult Function( _AddSlotsLoading value)?  addSlotsLoading,TResult Function( _AddSlotsSuccess value)?  addSlotsSuccess,TResult Function( _AddSlotsError value)?  addSlotsError,TResult Function( _DeleteSlotLoading value)?  deleteSlotLoading,TResult Function( _DeleteSlotSuccess value)?  deleteSlotSuccess,TResult Function( _DeleteSlotError value)?  deleteSlotError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GetScheduleLoading() when getScheduleLoading != null:
return getScheduleLoading(_that);case _GetScheduleSuccess() when getScheduleSuccess != null:
return getScheduleSuccess(_that);case _GetScheduleError() when getScheduleError != null:
return getScheduleError(_that);case _AddSlotsLoading() when addSlotsLoading != null:
return addSlotsLoading(_that);case _AddSlotsSuccess() when addSlotsSuccess != null:
return addSlotsSuccess(_that);case _AddSlotsError() when addSlotsError != null:
return addSlotsError(_that);case _DeleteSlotLoading() when deleteSlotLoading != null:
return deleteSlotLoading(_that);case _DeleteSlotSuccess() when deleteSlotSuccess != null:
return deleteSlotSuccess(_that);case _DeleteSlotError() when deleteSlotError != null:
return deleteSlotError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _GetScheduleLoading value)  getScheduleLoading,required TResult Function( _GetScheduleSuccess value)  getScheduleSuccess,required TResult Function( _GetScheduleError value)  getScheduleError,required TResult Function( _AddSlotsLoading value)  addSlotsLoading,required TResult Function( _AddSlotsSuccess value)  addSlotsSuccess,required TResult Function( _AddSlotsError value)  addSlotsError,required TResult Function( _DeleteSlotLoading value)  deleteSlotLoading,required TResult Function( _DeleteSlotSuccess value)  deleteSlotSuccess,required TResult Function( _DeleteSlotError value)  deleteSlotError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _GetScheduleLoading():
return getScheduleLoading(_that);case _GetScheduleSuccess():
return getScheduleSuccess(_that);case _GetScheduleError():
return getScheduleError(_that);case _AddSlotsLoading():
return addSlotsLoading(_that);case _AddSlotsSuccess():
return addSlotsSuccess(_that);case _AddSlotsError():
return addSlotsError(_that);case _DeleteSlotLoading():
return deleteSlotLoading(_that);case _DeleteSlotSuccess():
return deleteSlotSuccess(_that);case _DeleteSlotError():
return deleteSlotError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _GetScheduleLoading value)?  getScheduleLoading,TResult? Function( _GetScheduleSuccess value)?  getScheduleSuccess,TResult? Function( _GetScheduleError value)?  getScheduleError,TResult? Function( _AddSlotsLoading value)?  addSlotsLoading,TResult? Function( _AddSlotsSuccess value)?  addSlotsSuccess,TResult? Function( _AddSlotsError value)?  addSlotsError,TResult? Function( _DeleteSlotLoading value)?  deleteSlotLoading,TResult? Function( _DeleteSlotSuccess value)?  deleteSlotSuccess,TResult? Function( _DeleteSlotError value)?  deleteSlotError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GetScheduleLoading() when getScheduleLoading != null:
return getScheduleLoading(_that);case _GetScheduleSuccess() when getScheduleSuccess != null:
return getScheduleSuccess(_that);case _GetScheduleError() when getScheduleError != null:
return getScheduleError(_that);case _AddSlotsLoading() when addSlotsLoading != null:
return addSlotsLoading(_that);case _AddSlotsSuccess() when addSlotsSuccess != null:
return addSlotsSuccess(_that);case _AddSlotsError() when addSlotsError != null:
return addSlotsError(_that);case _DeleteSlotLoading() when deleteSlotLoading != null:
return deleteSlotLoading(_that);case _DeleteSlotSuccess() when deleteSlotSuccess != null:
return deleteSlotSuccess(_that);case _DeleteSlotError() when deleteSlotError != null:
return deleteSlotError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  getScheduleLoading,TResult Function( List<ScheduleData> schedule)?  getScheduleSuccess,TResult Function( String message)?  getScheduleError,TResult Function()?  addSlotsLoading,TResult Function( AddSlotsResponseModel response)?  addSlotsSuccess,TResult Function( String message)?  addSlotsError,TResult Function()?  deleteSlotLoading,TResult Function( String message)?  deleteSlotSuccess,TResult Function( String message)?  deleteSlotError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GetScheduleLoading() when getScheduleLoading != null:
return getScheduleLoading();case _GetScheduleSuccess() when getScheduleSuccess != null:
return getScheduleSuccess(_that.schedule);case _GetScheduleError() when getScheduleError != null:
return getScheduleError(_that.message);case _AddSlotsLoading() when addSlotsLoading != null:
return addSlotsLoading();case _AddSlotsSuccess() when addSlotsSuccess != null:
return addSlotsSuccess(_that.response);case _AddSlotsError() when addSlotsError != null:
return addSlotsError(_that.message);case _DeleteSlotLoading() when deleteSlotLoading != null:
return deleteSlotLoading();case _DeleteSlotSuccess() when deleteSlotSuccess != null:
return deleteSlotSuccess(_that.message);case _DeleteSlotError() when deleteSlotError != null:
return deleteSlotError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  getScheduleLoading,required TResult Function( List<ScheduleData> schedule)  getScheduleSuccess,required TResult Function( String message)  getScheduleError,required TResult Function()  addSlotsLoading,required TResult Function( AddSlotsResponseModel response)  addSlotsSuccess,required TResult Function( String message)  addSlotsError,required TResult Function()  deleteSlotLoading,required TResult Function( String message)  deleteSlotSuccess,required TResult Function( String message)  deleteSlotError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _GetScheduleLoading():
return getScheduleLoading();case _GetScheduleSuccess():
return getScheduleSuccess(_that.schedule);case _GetScheduleError():
return getScheduleError(_that.message);case _AddSlotsLoading():
return addSlotsLoading();case _AddSlotsSuccess():
return addSlotsSuccess(_that.response);case _AddSlotsError():
return addSlotsError(_that.message);case _DeleteSlotLoading():
return deleteSlotLoading();case _DeleteSlotSuccess():
return deleteSlotSuccess(_that.message);case _DeleteSlotError():
return deleteSlotError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  getScheduleLoading,TResult? Function( List<ScheduleData> schedule)?  getScheduleSuccess,TResult? Function( String message)?  getScheduleError,TResult? Function()?  addSlotsLoading,TResult? Function( AddSlotsResponseModel response)?  addSlotsSuccess,TResult? Function( String message)?  addSlotsError,TResult? Function()?  deleteSlotLoading,TResult? Function( String message)?  deleteSlotSuccess,TResult? Function( String message)?  deleteSlotError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GetScheduleLoading() when getScheduleLoading != null:
return getScheduleLoading();case _GetScheduleSuccess() when getScheduleSuccess != null:
return getScheduleSuccess(_that.schedule);case _GetScheduleError() when getScheduleError != null:
return getScheduleError(_that.message);case _AddSlotsLoading() when addSlotsLoading != null:
return addSlotsLoading();case _AddSlotsSuccess() when addSlotsSuccess != null:
return addSlotsSuccess(_that.response);case _AddSlotsError() when addSlotsError != null:
return addSlotsError(_that.message);case _DeleteSlotLoading() when deleteSlotLoading != null:
return deleteSlotLoading();case _DeleteSlotSuccess() when deleteSlotSuccess != null:
return deleteSlotSuccess(_that.message);case _DeleteSlotError() when deleteSlotError != null:
return deleteSlotError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ScheduleState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduleState.initial()';
}


}




/// @nodoc


class _GetScheduleLoading implements ScheduleState {
  const _GetScheduleLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetScheduleLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduleState.getScheduleLoading()';
}


}




/// @nodoc


class _GetScheduleSuccess implements ScheduleState {
  const _GetScheduleSuccess(final  List<ScheduleData> schedule): _schedule = schedule;
  

 final  List<ScheduleData> _schedule;
 List<ScheduleData> get schedule {
  if (_schedule is EqualUnmodifiableListView) return _schedule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schedule);
}


/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetScheduleSuccessCopyWith<_GetScheduleSuccess> get copyWith => __$GetScheduleSuccessCopyWithImpl<_GetScheduleSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetScheduleSuccess&&const DeepCollectionEquality().equals(other._schedule, _schedule));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_schedule));

@override
String toString() {
  return 'ScheduleState.getScheduleSuccess(schedule: $schedule)';
}


}

/// @nodoc
abstract mixin class _$GetScheduleSuccessCopyWith<$Res> implements $ScheduleStateCopyWith<$Res> {
  factory _$GetScheduleSuccessCopyWith(_GetScheduleSuccess value, $Res Function(_GetScheduleSuccess) _then) = __$GetScheduleSuccessCopyWithImpl;
@useResult
$Res call({
 List<ScheduleData> schedule
});




}
/// @nodoc
class __$GetScheduleSuccessCopyWithImpl<$Res>
    implements _$GetScheduleSuccessCopyWith<$Res> {
  __$GetScheduleSuccessCopyWithImpl(this._self, this._then);

  final _GetScheduleSuccess _self;
  final $Res Function(_GetScheduleSuccess) _then;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? schedule = null,}) {
  return _then(_GetScheduleSuccess(
null == schedule ? _self._schedule : schedule // ignore: cast_nullable_to_non_nullable
as List<ScheduleData>,
  ));
}


}

/// @nodoc


class _GetScheduleError implements ScheduleState {
  const _GetScheduleError({required this.message});
  

 final  String message;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetScheduleErrorCopyWith<_GetScheduleError> get copyWith => __$GetScheduleErrorCopyWithImpl<_GetScheduleError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetScheduleError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduleState.getScheduleError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetScheduleErrorCopyWith<$Res> implements $ScheduleStateCopyWith<$Res> {
  factory _$GetScheduleErrorCopyWith(_GetScheduleError value, $Res Function(_GetScheduleError) _then) = __$GetScheduleErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetScheduleErrorCopyWithImpl<$Res>
    implements _$GetScheduleErrorCopyWith<$Res> {
  __$GetScheduleErrorCopyWithImpl(this._self, this._then);

  final _GetScheduleError _self;
  final $Res Function(_GetScheduleError) _then;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetScheduleError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddSlotsLoading implements ScheduleState {
  const _AddSlotsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddSlotsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduleState.addSlotsLoading()';
}


}




/// @nodoc


class _AddSlotsSuccess implements ScheduleState {
  const _AddSlotsSuccess(this.response);
  

 final  AddSlotsResponseModel response;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddSlotsSuccessCopyWith<_AddSlotsSuccess> get copyWith => __$AddSlotsSuccessCopyWithImpl<_AddSlotsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddSlotsSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'ScheduleState.addSlotsSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class _$AddSlotsSuccessCopyWith<$Res> implements $ScheduleStateCopyWith<$Res> {
  factory _$AddSlotsSuccessCopyWith(_AddSlotsSuccess value, $Res Function(_AddSlotsSuccess) _then) = __$AddSlotsSuccessCopyWithImpl;
@useResult
$Res call({
 AddSlotsResponseModel response
});




}
/// @nodoc
class __$AddSlotsSuccessCopyWithImpl<$Res>
    implements _$AddSlotsSuccessCopyWith<$Res> {
  __$AddSlotsSuccessCopyWithImpl(this._self, this._then);

  final _AddSlotsSuccess _self;
  final $Res Function(_AddSlotsSuccess) _then;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(_AddSlotsSuccess(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as AddSlotsResponseModel,
  ));
}


}

/// @nodoc


class _AddSlotsError implements ScheduleState {
  const _AddSlotsError({required this.message});
  

 final  String message;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddSlotsErrorCopyWith<_AddSlotsError> get copyWith => __$AddSlotsErrorCopyWithImpl<_AddSlotsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddSlotsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduleState.addSlotsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AddSlotsErrorCopyWith<$Res> implements $ScheduleStateCopyWith<$Res> {
  factory _$AddSlotsErrorCopyWith(_AddSlotsError value, $Res Function(_AddSlotsError) _then) = __$AddSlotsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AddSlotsErrorCopyWithImpl<$Res>
    implements _$AddSlotsErrorCopyWith<$Res> {
  __$AddSlotsErrorCopyWithImpl(this._self, this._then);

  final _AddSlotsError _self;
  final $Res Function(_AddSlotsError) _then;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AddSlotsError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteSlotLoading implements ScheduleState {
  const _DeleteSlotLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSlotLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduleState.deleteSlotLoading()';
}


}




/// @nodoc


class _DeleteSlotSuccess implements ScheduleState {
  const _DeleteSlotSuccess(this.message);
  

 final  String message;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSlotSuccessCopyWith<_DeleteSlotSuccess> get copyWith => __$DeleteSlotSuccessCopyWithImpl<_DeleteSlotSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSlotSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduleState.deleteSlotSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DeleteSlotSuccessCopyWith<$Res> implements $ScheduleStateCopyWith<$Res> {
  factory _$DeleteSlotSuccessCopyWith(_DeleteSlotSuccess value, $Res Function(_DeleteSlotSuccess) _then) = __$DeleteSlotSuccessCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DeleteSlotSuccessCopyWithImpl<$Res>
    implements _$DeleteSlotSuccessCopyWith<$Res> {
  __$DeleteSlotSuccessCopyWithImpl(this._self, this._then);

  final _DeleteSlotSuccess _self;
  final $Res Function(_DeleteSlotSuccess) _then;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DeleteSlotSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteSlotError implements ScheduleState {
  const _DeleteSlotError({required this.message});
  

 final  String message;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSlotErrorCopyWith<_DeleteSlotError> get copyWith => __$DeleteSlotErrorCopyWithImpl<_DeleteSlotError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSlotError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduleState.deleteSlotError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DeleteSlotErrorCopyWith<$Res> implements $ScheduleStateCopyWith<$Res> {
  factory _$DeleteSlotErrorCopyWith(_DeleteSlotError value, $Res Function(_DeleteSlotError) _then) = __$DeleteSlotErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DeleteSlotErrorCopyWithImpl<$Res>
    implements _$DeleteSlotErrorCopyWith<$Res> {
  __$DeleteSlotErrorCopyWithImpl(this._self, this._then);

  final _DeleteSlotError _self;
  final $Res Function(_DeleteSlotError) _then;

/// Create a copy of ScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DeleteSlotError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
