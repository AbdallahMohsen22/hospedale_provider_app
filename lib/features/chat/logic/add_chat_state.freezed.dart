// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddChatState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddChatState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddChatState()';
}


}

/// @nodoc
class $AddChatStateCopyWith<$Res>  {
$AddChatStateCopyWith(AddChatState _, $Res Function(AddChatState) __);
}


/// Adds pattern-matching-related methods to [AddChatState].
extension AddChatStatePatterns on AddChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _FetchDoctorsLoading value)?  fetchDoctorsLoading,TResult Function( _FetchDoctorsSuccess value)?  fetchDoctorsSuccess,TResult Function( _FetchDoctorsError value)?  fetchDoctorsError,TResult Function( _StartChatLoading value)?  startChatLoading,TResult Function( _StartChatSuccess value)?  startChatSuccess,TResult Function( _StartChatError value)?  startChatError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FetchDoctorsLoading() when fetchDoctorsLoading != null:
return fetchDoctorsLoading(_that);case _FetchDoctorsSuccess() when fetchDoctorsSuccess != null:
return fetchDoctorsSuccess(_that);case _FetchDoctorsError() when fetchDoctorsError != null:
return fetchDoctorsError(_that);case _StartChatLoading() when startChatLoading != null:
return startChatLoading(_that);case _StartChatSuccess() when startChatSuccess != null:
return startChatSuccess(_that);case _StartChatError() when startChatError != null:
return startChatError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _FetchDoctorsLoading value)  fetchDoctorsLoading,required TResult Function( _FetchDoctorsSuccess value)  fetchDoctorsSuccess,required TResult Function( _FetchDoctorsError value)  fetchDoctorsError,required TResult Function( _StartChatLoading value)  startChatLoading,required TResult Function( _StartChatSuccess value)  startChatSuccess,required TResult Function( _StartChatError value)  startChatError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _FetchDoctorsLoading():
return fetchDoctorsLoading(_that);case _FetchDoctorsSuccess():
return fetchDoctorsSuccess(_that);case _FetchDoctorsError():
return fetchDoctorsError(_that);case _StartChatLoading():
return startChatLoading(_that);case _StartChatSuccess():
return startChatSuccess(_that);case _StartChatError():
return startChatError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _FetchDoctorsLoading value)?  fetchDoctorsLoading,TResult? Function( _FetchDoctorsSuccess value)?  fetchDoctorsSuccess,TResult? Function( _FetchDoctorsError value)?  fetchDoctorsError,TResult? Function( _StartChatLoading value)?  startChatLoading,TResult? Function( _StartChatSuccess value)?  startChatSuccess,TResult? Function( _StartChatError value)?  startChatError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FetchDoctorsLoading() when fetchDoctorsLoading != null:
return fetchDoctorsLoading(_that);case _FetchDoctorsSuccess() when fetchDoctorsSuccess != null:
return fetchDoctorsSuccess(_that);case _FetchDoctorsError() when fetchDoctorsError != null:
return fetchDoctorsError(_that);case _StartChatLoading() when startChatLoading != null:
return startChatLoading(_that);case _StartChatSuccess() when startChatSuccess != null:
return startChatSuccess(_that);case _StartChatError() when startChatError != null:
return startChatError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  fetchDoctorsLoading,TResult Function( List<MyDoctorModel> doctors)?  fetchDoctorsSuccess,TResult Function( String message)?  fetchDoctorsError,TResult Function()?  startChatLoading,TResult Function( AddChatResponseData data)?  startChatSuccess,TResult Function( String message)?  startChatError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FetchDoctorsLoading() when fetchDoctorsLoading != null:
return fetchDoctorsLoading();case _FetchDoctorsSuccess() when fetchDoctorsSuccess != null:
return fetchDoctorsSuccess(_that.doctors);case _FetchDoctorsError() when fetchDoctorsError != null:
return fetchDoctorsError(_that.message);case _StartChatLoading() when startChatLoading != null:
return startChatLoading();case _StartChatSuccess() when startChatSuccess != null:
return startChatSuccess(_that.data);case _StartChatError() when startChatError != null:
return startChatError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  fetchDoctorsLoading,required TResult Function( List<MyDoctorModel> doctors)  fetchDoctorsSuccess,required TResult Function( String message)  fetchDoctorsError,required TResult Function()  startChatLoading,required TResult Function( AddChatResponseData data)  startChatSuccess,required TResult Function( String message)  startChatError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _FetchDoctorsLoading():
return fetchDoctorsLoading();case _FetchDoctorsSuccess():
return fetchDoctorsSuccess(_that.doctors);case _FetchDoctorsError():
return fetchDoctorsError(_that.message);case _StartChatLoading():
return startChatLoading();case _StartChatSuccess():
return startChatSuccess(_that.data);case _StartChatError():
return startChatError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  fetchDoctorsLoading,TResult? Function( List<MyDoctorModel> doctors)?  fetchDoctorsSuccess,TResult? Function( String message)?  fetchDoctorsError,TResult? Function()?  startChatLoading,TResult? Function( AddChatResponseData data)?  startChatSuccess,TResult? Function( String message)?  startChatError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FetchDoctorsLoading() when fetchDoctorsLoading != null:
return fetchDoctorsLoading();case _FetchDoctorsSuccess() when fetchDoctorsSuccess != null:
return fetchDoctorsSuccess(_that.doctors);case _FetchDoctorsError() when fetchDoctorsError != null:
return fetchDoctorsError(_that.message);case _StartChatLoading() when startChatLoading != null:
return startChatLoading();case _StartChatSuccess() when startChatSuccess != null:
return startChatSuccess(_that.data);case _StartChatError() when startChatError != null:
return startChatError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AddChatState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddChatState.initial()';
}


}




/// @nodoc


class _FetchDoctorsLoading implements AddChatState {
  const _FetchDoctorsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchDoctorsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddChatState.fetchDoctorsLoading()';
}


}




/// @nodoc


class _FetchDoctorsSuccess implements AddChatState {
  const _FetchDoctorsSuccess(final  List<MyDoctorModel> doctors): _doctors = doctors;
  

 final  List<MyDoctorModel> _doctors;
 List<MyDoctorModel> get doctors {
  if (_doctors is EqualUnmodifiableListView) return _doctors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_doctors);
}


/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchDoctorsSuccessCopyWith<_FetchDoctorsSuccess> get copyWith => __$FetchDoctorsSuccessCopyWithImpl<_FetchDoctorsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchDoctorsSuccess&&const DeepCollectionEquality().equals(other._doctors, _doctors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_doctors));

@override
String toString() {
  return 'AddChatState.fetchDoctorsSuccess(doctors: $doctors)';
}


}

/// @nodoc
abstract mixin class _$FetchDoctorsSuccessCopyWith<$Res> implements $AddChatStateCopyWith<$Res> {
  factory _$FetchDoctorsSuccessCopyWith(_FetchDoctorsSuccess value, $Res Function(_FetchDoctorsSuccess) _then) = __$FetchDoctorsSuccessCopyWithImpl;
@useResult
$Res call({
 List<MyDoctorModel> doctors
});




}
/// @nodoc
class __$FetchDoctorsSuccessCopyWithImpl<$Res>
    implements _$FetchDoctorsSuccessCopyWith<$Res> {
  __$FetchDoctorsSuccessCopyWithImpl(this._self, this._then);

  final _FetchDoctorsSuccess _self;
  final $Res Function(_FetchDoctorsSuccess) _then;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? doctors = null,}) {
  return _then(_FetchDoctorsSuccess(
null == doctors ? _self._doctors : doctors // ignore: cast_nullable_to_non_nullable
as List<MyDoctorModel>,
  ));
}


}

/// @nodoc


class _FetchDoctorsError implements AddChatState {
  const _FetchDoctorsError(this.message);
  

 final  String message;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchDoctorsErrorCopyWith<_FetchDoctorsError> get copyWith => __$FetchDoctorsErrorCopyWithImpl<_FetchDoctorsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchDoctorsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddChatState.fetchDoctorsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FetchDoctorsErrorCopyWith<$Res> implements $AddChatStateCopyWith<$Res> {
  factory _$FetchDoctorsErrorCopyWith(_FetchDoctorsError value, $Res Function(_FetchDoctorsError) _then) = __$FetchDoctorsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FetchDoctorsErrorCopyWithImpl<$Res>
    implements _$FetchDoctorsErrorCopyWith<$Res> {
  __$FetchDoctorsErrorCopyWithImpl(this._self, this._then);

  final _FetchDoctorsError _self;
  final $Res Function(_FetchDoctorsError) _then;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_FetchDoctorsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _StartChatLoading implements AddChatState {
  const _StartChatLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartChatLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddChatState.startChatLoading()';
}


}




/// @nodoc


class _StartChatSuccess implements AddChatState {
  const _StartChatSuccess(this.data);
  

 final  AddChatResponseData data;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartChatSuccessCopyWith<_StartChatSuccess> get copyWith => __$StartChatSuccessCopyWithImpl<_StartChatSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartChatSuccess&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'AddChatState.startChatSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class _$StartChatSuccessCopyWith<$Res> implements $AddChatStateCopyWith<$Res> {
  factory _$StartChatSuccessCopyWith(_StartChatSuccess value, $Res Function(_StartChatSuccess) _then) = __$StartChatSuccessCopyWithImpl;
@useResult
$Res call({
 AddChatResponseData data
});




}
/// @nodoc
class __$StartChatSuccessCopyWithImpl<$Res>
    implements _$StartChatSuccessCopyWith<$Res> {
  __$StartChatSuccessCopyWithImpl(this._self, this._then);

  final _StartChatSuccess _self;
  final $Res Function(_StartChatSuccess) _then;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_StartChatSuccess(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AddChatResponseData,
  ));
}


}

/// @nodoc


class _StartChatError implements AddChatState {
  const _StartChatError(this.message);
  

 final  String message;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartChatErrorCopyWith<_StartChatError> get copyWith => __$StartChatErrorCopyWithImpl<_StartChatError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartChatError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddChatState.startChatError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$StartChatErrorCopyWith<$Res> implements $AddChatStateCopyWith<$Res> {
  factory _$StartChatErrorCopyWith(_StartChatError value, $Res Function(_StartChatError) _then) = __$StartChatErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$StartChatErrorCopyWithImpl<$Res>
    implements _$StartChatErrorCopyWith<$Res> {
  __$StartChatErrorCopyWithImpl(this._self, this._then);

  final _StartChatError _self;
  final $Res Function(_StartChatError) _then;

/// Create a copy of AddChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_StartChatError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
