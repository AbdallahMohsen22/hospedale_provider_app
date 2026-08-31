// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nurse_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NurseProfileState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NurseProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseProfileState()';
}


}

/// @nodoc
class $NurseProfileStateCopyWith<$Res>  {
$NurseProfileStateCopyWith(NurseProfileState _, $Res Function(NurseProfileState) __);
}


/// Adds pattern-matching-related methods to [NurseProfileState].
extension NurseProfileStatePatterns on NurseProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _ProfileLoading value)?  profileLoading,TResult Function( _ProfileSuccess value)?  profileSuccess,TResult Function( _ProfileError value)?  profileError,TResult Function( _ShiftLoading value)?  shiftLoading,TResult Function( _ShiftSuccess value)?  shiftSuccess,TResult Function( _ShiftError value)?  shiftError,TResult Function( _AvailabilityLoading value)?  availabilityLoading,TResult Function( _AvailabilitySuccess value)?  availabilitySuccess,TResult Function( _AvailabilityError value)?  availabilityError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _ProfileLoading() when profileLoading != null:
return profileLoading(_that);case _ProfileSuccess() when profileSuccess != null:
return profileSuccess(_that);case _ProfileError() when profileError != null:
return profileError(_that);case _ShiftLoading() when shiftLoading != null:
return shiftLoading(_that);case _ShiftSuccess() when shiftSuccess != null:
return shiftSuccess(_that);case _ShiftError() when shiftError != null:
return shiftError(_that);case _AvailabilityLoading() when availabilityLoading != null:
return availabilityLoading(_that);case _AvailabilitySuccess() when availabilitySuccess != null:
return availabilitySuccess(_that);case _AvailabilityError() when availabilityError != null:
return availabilityError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _ProfileLoading value)  profileLoading,required TResult Function( _ProfileSuccess value)  profileSuccess,required TResult Function( _ProfileError value)  profileError,required TResult Function( _ShiftLoading value)  shiftLoading,required TResult Function( _ShiftSuccess value)  shiftSuccess,required TResult Function( _ShiftError value)  shiftError,required TResult Function( _AvailabilityLoading value)  availabilityLoading,required TResult Function( _AvailabilitySuccess value)  availabilitySuccess,required TResult Function( _AvailabilityError value)  availabilityError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _ProfileLoading():
return profileLoading(_that);case _ProfileSuccess():
return profileSuccess(_that);case _ProfileError():
return profileError(_that);case _ShiftLoading():
return shiftLoading(_that);case _ShiftSuccess():
return shiftSuccess(_that);case _ShiftError():
return shiftError(_that);case _AvailabilityLoading():
return availabilityLoading(_that);case _AvailabilitySuccess():
return availabilitySuccess(_that);case _AvailabilityError():
return availabilityError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _ProfileLoading value)?  profileLoading,TResult? Function( _ProfileSuccess value)?  profileSuccess,TResult? Function( _ProfileError value)?  profileError,TResult? Function( _ShiftLoading value)?  shiftLoading,TResult? Function( _ShiftSuccess value)?  shiftSuccess,TResult? Function( _ShiftError value)?  shiftError,TResult? Function( _AvailabilityLoading value)?  availabilityLoading,TResult? Function( _AvailabilitySuccess value)?  availabilitySuccess,TResult? Function( _AvailabilityError value)?  availabilityError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _ProfileLoading() when profileLoading != null:
return profileLoading(_that);case _ProfileSuccess() when profileSuccess != null:
return profileSuccess(_that);case _ProfileError() when profileError != null:
return profileError(_that);case _ShiftLoading() when shiftLoading != null:
return shiftLoading(_that);case _ShiftSuccess() when shiftSuccess != null:
return shiftSuccess(_that);case _ShiftError() when shiftError != null:
return shiftError(_that);case _AvailabilityLoading() when availabilityLoading != null:
return availabilityLoading(_that);case _AvailabilitySuccess() when availabilitySuccess != null:
return availabilitySuccess(_that);case _AvailabilityError() when availabilityError != null:
return availabilityError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  profileLoading,TResult Function( NurseProfileData profile)?  profileSuccess,TResult Function( String message)?  profileError,TResult Function()?  shiftLoading,TResult Function( NurseShiftStatusData shift)?  shiftSuccess,TResult Function( String message)?  shiftError,TResult Function()?  availabilityLoading,TResult Function( NurseAvailabilityData availability)?  availabilitySuccess,TResult Function( String message)?  availabilityError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _ProfileLoading() when profileLoading != null:
return profileLoading();case _ProfileSuccess() when profileSuccess != null:
return profileSuccess(_that.profile);case _ProfileError() when profileError != null:
return profileError(_that.message);case _ShiftLoading() when shiftLoading != null:
return shiftLoading();case _ShiftSuccess() when shiftSuccess != null:
return shiftSuccess(_that.shift);case _ShiftError() when shiftError != null:
return shiftError(_that.message);case _AvailabilityLoading() when availabilityLoading != null:
return availabilityLoading();case _AvailabilitySuccess() when availabilitySuccess != null:
return availabilitySuccess(_that.availability);case _AvailabilityError() when availabilityError != null:
return availabilityError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  profileLoading,required TResult Function( NurseProfileData profile)  profileSuccess,required TResult Function( String message)  profileError,required TResult Function()  shiftLoading,required TResult Function( NurseShiftStatusData shift)  shiftSuccess,required TResult Function( String message)  shiftError,required TResult Function()  availabilityLoading,required TResult Function( NurseAvailabilityData availability)  availabilitySuccess,required TResult Function( String message)  availabilityError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _ProfileLoading():
return profileLoading();case _ProfileSuccess():
return profileSuccess(_that.profile);case _ProfileError():
return profileError(_that.message);case _ShiftLoading():
return shiftLoading();case _ShiftSuccess():
return shiftSuccess(_that.shift);case _ShiftError():
return shiftError(_that.message);case _AvailabilityLoading():
return availabilityLoading();case _AvailabilitySuccess():
return availabilitySuccess(_that.availability);case _AvailabilityError():
return availabilityError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  profileLoading,TResult? Function( NurseProfileData profile)?  profileSuccess,TResult? Function( String message)?  profileError,TResult? Function()?  shiftLoading,TResult? Function( NurseShiftStatusData shift)?  shiftSuccess,TResult? Function( String message)?  shiftError,TResult? Function()?  availabilityLoading,TResult? Function( NurseAvailabilityData availability)?  availabilitySuccess,TResult? Function( String message)?  availabilityError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _ProfileLoading() when profileLoading != null:
return profileLoading();case _ProfileSuccess() when profileSuccess != null:
return profileSuccess(_that.profile);case _ProfileError() when profileError != null:
return profileError(_that.message);case _ShiftLoading() when shiftLoading != null:
return shiftLoading();case _ShiftSuccess() when shiftSuccess != null:
return shiftSuccess(_that.shift);case _ShiftError() when shiftError != null:
return shiftError(_that.message);case _AvailabilityLoading() when availabilityLoading != null:
return availabilityLoading();case _AvailabilitySuccess() when availabilitySuccess != null:
return availabilitySuccess(_that.availability);case _AvailabilityError() when availabilityError != null:
return availabilityError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NurseProfileState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseProfileState.initial()';
}


}




/// @nodoc


class _ProfileLoading implements NurseProfileState {
  const _ProfileLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseProfileState.profileLoading()';
}


}




/// @nodoc


class _ProfileSuccess implements NurseProfileState {
  const _ProfileSuccess(this.profile);
  

 final  NurseProfileData profile;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileSuccessCopyWith<_ProfileSuccess> get copyWith => __$ProfileSuccessCopyWithImpl<_ProfileSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileSuccess&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode => Object.hash(runtimeType,profile);

@override
String toString() {
  return 'NurseProfileState.profileSuccess(profile: $profile)';
}


}

/// @nodoc
abstract mixin class _$ProfileSuccessCopyWith<$Res> implements $NurseProfileStateCopyWith<$Res> {
  factory _$ProfileSuccessCopyWith(_ProfileSuccess value, $Res Function(_ProfileSuccess) _then) = __$ProfileSuccessCopyWithImpl;
@useResult
$Res call({
 NurseProfileData profile
});




}
/// @nodoc
class __$ProfileSuccessCopyWithImpl<$Res>
    implements _$ProfileSuccessCopyWith<$Res> {
  __$ProfileSuccessCopyWithImpl(this._self, this._then);

  final _ProfileSuccess _self;
  final $Res Function(_ProfileSuccess) _then;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,}) {
  return _then(_ProfileSuccess(
null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as NurseProfileData,
  ));
}


}

/// @nodoc


class _ProfileError implements NurseProfileState {
  const _ProfileError(this.message);
  

 final  String message;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileErrorCopyWith<_ProfileError> get copyWith => __$ProfileErrorCopyWithImpl<_ProfileError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NurseProfileState.profileError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ProfileErrorCopyWith<$Res> implements $NurseProfileStateCopyWith<$Res> {
  factory _$ProfileErrorCopyWith(_ProfileError value, $Res Function(_ProfileError) _then) = __$ProfileErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ProfileErrorCopyWithImpl<$Res>
    implements _$ProfileErrorCopyWith<$Res> {
  __$ProfileErrorCopyWithImpl(this._self, this._then);

  final _ProfileError _self;
  final $Res Function(_ProfileError) _then;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ProfileError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ShiftLoading implements NurseProfileState {
  const _ShiftLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseProfileState.shiftLoading()';
}


}




/// @nodoc


class _ShiftSuccess implements NurseProfileState {
  const _ShiftSuccess(this.shift);
  

 final  NurseShiftStatusData shift;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftSuccessCopyWith<_ShiftSuccess> get copyWith => __$ShiftSuccessCopyWithImpl<_ShiftSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftSuccess&&(identical(other.shift, shift) || other.shift == shift));
}


@override
int get hashCode => Object.hash(runtimeType,shift);

@override
String toString() {
  return 'NurseProfileState.shiftSuccess(shift: $shift)';
}


}

/// @nodoc
abstract mixin class _$ShiftSuccessCopyWith<$Res> implements $NurseProfileStateCopyWith<$Res> {
  factory _$ShiftSuccessCopyWith(_ShiftSuccess value, $Res Function(_ShiftSuccess) _then) = __$ShiftSuccessCopyWithImpl;
@useResult
$Res call({
 NurseShiftStatusData shift
});




}
/// @nodoc
class __$ShiftSuccessCopyWithImpl<$Res>
    implements _$ShiftSuccessCopyWith<$Res> {
  __$ShiftSuccessCopyWithImpl(this._self, this._then);

  final _ShiftSuccess _self;
  final $Res Function(_ShiftSuccess) _then;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shift = null,}) {
  return _then(_ShiftSuccess(
null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as NurseShiftStatusData,
  ));
}


}

/// @nodoc


class _ShiftError implements NurseProfileState {
  const _ShiftError(this.message);
  

 final  String message;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftErrorCopyWith<_ShiftError> get copyWith => __$ShiftErrorCopyWithImpl<_ShiftError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NurseProfileState.shiftError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ShiftErrorCopyWith<$Res> implements $NurseProfileStateCopyWith<$Res> {
  factory _$ShiftErrorCopyWith(_ShiftError value, $Res Function(_ShiftError) _then) = __$ShiftErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ShiftErrorCopyWithImpl<$Res>
    implements _$ShiftErrorCopyWith<$Res> {
  __$ShiftErrorCopyWithImpl(this._self, this._then);

  final _ShiftError _self;
  final $Res Function(_ShiftError) _then;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ShiftError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AvailabilityLoading implements NurseProfileState {
  const _AvailabilityLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailabilityLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseProfileState.availabilityLoading()';
}


}




/// @nodoc


class _AvailabilitySuccess implements NurseProfileState {
  const _AvailabilitySuccess(this.availability);
  

 final  NurseAvailabilityData availability;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailabilitySuccessCopyWith<_AvailabilitySuccess> get copyWith => __$AvailabilitySuccessCopyWithImpl<_AvailabilitySuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailabilitySuccess&&(identical(other.availability, availability) || other.availability == availability));
}


@override
int get hashCode => Object.hash(runtimeType,availability);

@override
String toString() {
  return 'NurseProfileState.availabilitySuccess(availability: $availability)';
}


}

/// @nodoc
abstract mixin class _$AvailabilitySuccessCopyWith<$Res> implements $NurseProfileStateCopyWith<$Res> {
  factory _$AvailabilitySuccessCopyWith(_AvailabilitySuccess value, $Res Function(_AvailabilitySuccess) _then) = __$AvailabilitySuccessCopyWithImpl;
@useResult
$Res call({
 NurseAvailabilityData availability
});




}
/// @nodoc
class __$AvailabilitySuccessCopyWithImpl<$Res>
    implements _$AvailabilitySuccessCopyWith<$Res> {
  __$AvailabilitySuccessCopyWithImpl(this._self, this._then);

  final _AvailabilitySuccess _self;
  final $Res Function(_AvailabilitySuccess) _then;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? availability = null,}) {
  return _then(_AvailabilitySuccess(
null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as NurseAvailabilityData,
  ));
}


}

/// @nodoc


class _AvailabilityError implements NurseProfileState {
  const _AvailabilityError(this.message);
  

 final  String message;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailabilityErrorCopyWith<_AvailabilityError> get copyWith => __$AvailabilityErrorCopyWithImpl<_AvailabilityError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailabilityError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NurseProfileState.availabilityError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AvailabilityErrorCopyWith<$Res> implements $NurseProfileStateCopyWith<$Res> {
  factory _$AvailabilityErrorCopyWith(_AvailabilityError value, $Res Function(_AvailabilityError) _then) = __$AvailabilityErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AvailabilityErrorCopyWithImpl<$Res>
    implements _$AvailabilityErrorCopyWith<$Res> {
  __$AvailabilityErrorCopyWithImpl(this._self, this._then);

  final _AvailabilityError _self;
  final $Res Function(_AvailabilityError) _then;

/// Create a copy of NurseProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AvailabilityError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
