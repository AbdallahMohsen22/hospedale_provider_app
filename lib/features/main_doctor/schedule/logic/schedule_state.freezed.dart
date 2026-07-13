// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ScheduleState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScheduleStateCopyWith<$Res> {
  factory $ScheduleStateCopyWith(
          ScheduleState value, $Res Function(ScheduleState) then) =
      _$ScheduleStateCopyWithImpl<$Res, ScheduleState>;
}

/// @nodoc
class _$ScheduleStateCopyWithImpl<$Res, $Val extends ScheduleState>
    implements $ScheduleStateCopyWith<$Res> {
  _$ScheduleStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'ScheduleState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements ScheduleState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$GetScheduleLoadingImplCopyWith<$Res> {
  factory _$$GetScheduleLoadingImplCopyWith(_$GetScheduleLoadingImpl value,
          $Res Function(_$GetScheduleLoadingImpl) then) =
      __$$GetScheduleLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetScheduleLoadingImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$GetScheduleLoadingImpl>
    implements _$$GetScheduleLoadingImplCopyWith<$Res> {
  __$$GetScheduleLoadingImplCopyWithImpl(_$GetScheduleLoadingImpl _value,
      $Res Function(_$GetScheduleLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GetScheduleLoadingImpl implements _GetScheduleLoading {
  const _$GetScheduleLoadingImpl();

  @override
  String toString() {
    return 'ScheduleState.getScheduleLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetScheduleLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return getScheduleLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return getScheduleLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (getScheduleLoading != null) {
      return getScheduleLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return getScheduleLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return getScheduleLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (getScheduleLoading != null) {
      return getScheduleLoading(this);
    }
    return orElse();
  }
}

abstract class _GetScheduleLoading implements ScheduleState {
  const factory _GetScheduleLoading() = _$GetScheduleLoadingImpl;
}

/// @nodoc
abstract class _$$GetScheduleSuccessImplCopyWith<$Res> {
  factory _$$GetScheduleSuccessImplCopyWith(_$GetScheduleSuccessImpl value,
          $Res Function(_$GetScheduleSuccessImpl) then) =
      __$$GetScheduleSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<ScheduleData> schedule});
}

/// @nodoc
class __$$GetScheduleSuccessImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$GetScheduleSuccessImpl>
    implements _$$GetScheduleSuccessImplCopyWith<$Res> {
  __$$GetScheduleSuccessImplCopyWithImpl(_$GetScheduleSuccessImpl _value,
      $Res Function(_$GetScheduleSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schedule = null,
  }) {
    return _then(_$GetScheduleSuccessImpl(
      null == schedule
          ? _value._schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<ScheduleData>,
    ));
  }
}

/// @nodoc

class _$GetScheduleSuccessImpl implements _GetScheduleSuccess {
  const _$GetScheduleSuccessImpl(final List<ScheduleData> schedule)
      : _schedule = schedule;

  final List<ScheduleData> _schedule;
  @override
  List<ScheduleData> get schedule {
    if (_schedule is EqualUnmodifiableListView) return _schedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schedule);
  }

  @override
  String toString() {
    return 'ScheduleState.getScheduleSuccess(schedule: $schedule)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetScheduleSuccessImpl &&
            const DeepCollectionEquality().equals(other._schedule, _schedule));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_schedule));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetScheduleSuccessImplCopyWith<_$GetScheduleSuccessImpl> get copyWith =>
      __$$GetScheduleSuccessImplCopyWithImpl<_$GetScheduleSuccessImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return getScheduleSuccess(schedule);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return getScheduleSuccess?.call(schedule);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (getScheduleSuccess != null) {
      return getScheduleSuccess(schedule);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return getScheduleSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return getScheduleSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (getScheduleSuccess != null) {
      return getScheduleSuccess(this);
    }
    return orElse();
  }
}

abstract class _GetScheduleSuccess implements ScheduleState {
  const factory _GetScheduleSuccess(final List<ScheduleData> schedule) =
      _$GetScheduleSuccessImpl;

  List<ScheduleData> get schedule;
  @JsonKey(ignore: true)
  _$$GetScheduleSuccessImplCopyWith<_$GetScheduleSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetScheduleErrorImplCopyWith<$Res> {
  factory _$$GetScheduleErrorImplCopyWith(_$GetScheduleErrorImpl value,
          $Res Function(_$GetScheduleErrorImpl) then) =
      __$$GetScheduleErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$GetScheduleErrorImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$GetScheduleErrorImpl>
    implements _$$GetScheduleErrorImplCopyWith<$Res> {
  __$$GetScheduleErrorImplCopyWithImpl(_$GetScheduleErrorImpl _value,
      $Res Function(_$GetScheduleErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$GetScheduleErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetScheduleErrorImpl implements _GetScheduleError {
  const _$GetScheduleErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'ScheduleState.getScheduleError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetScheduleErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetScheduleErrorImplCopyWith<_$GetScheduleErrorImpl> get copyWith =>
      __$$GetScheduleErrorImplCopyWithImpl<_$GetScheduleErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return getScheduleError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return getScheduleError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (getScheduleError != null) {
      return getScheduleError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return getScheduleError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return getScheduleError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (getScheduleError != null) {
      return getScheduleError(this);
    }
    return orElse();
  }
}

abstract class _GetScheduleError implements ScheduleState {
  const factory _GetScheduleError({required final String message}) =
      _$GetScheduleErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$GetScheduleErrorImplCopyWith<_$GetScheduleErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddSlotsLoadingImplCopyWith<$Res> {
  factory _$$AddSlotsLoadingImplCopyWith(_$AddSlotsLoadingImpl value,
          $Res Function(_$AddSlotsLoadingImpl) then) =
      __$$AddSlotsLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddSlotsLoadingImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$AddSlotsLoadingImpl>
    implements _$$AddSlotsLoadingImplCopyWith<$Res> {
  __$$AddSlotsLoadingImplCopyWithImpl(
      _$AddSlotsLoadingImpl _value, $Res Function(_$AddSlotsLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AddSlotsLoadingImpl implements _AddSlotsLoading {
  const _$AddSlotsLoadingImpl();

  @override
  String toString() {
    return 'ScheduleState.addSlotsLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddSlotsLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return addSlotsLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return addSlotsLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (addSlotsLoading != null) {
      return addSlotsLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return addSlotsLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return addSlotsLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (addSlotsLoading != null) {
      return addSlotsLoading(this);
    }
    return orElse();
  }
}

abstract class _AddSlotsLoading implements ScheduleState {
  const factory _AddSlotsLoading() = _$AddSlotsLoadingImpl;
}

/// @nodoc
abstract class _$$AddSlotsSuccessImplCopyWith<$Res> {
  factory _$$AddSlotsSuccessImplCopyWith(_$AddSlotsSuccessImpl value,
          $Res Function(_$AddSlotsSuccessImpl) then) =
      __$$AddSlotsSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({AddSlotsResponseModel response});
}

/// @nodoc
class __$$AddSlotsSuccessImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$AddSlotsSuccessImpl>
    implements _$$AddSlotsSuccessImplCopyWith<$Res> {
  __$$AddSlotsSuccessImplCopyWithImpl(
      _$AddSlotsSuccessImpl _value, $Res Function(_$AddSlotsSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? response = null,
  }) {
    return _then(_$AddSlotsSuccessImpl(
      null == response
          ? _value.response
          : response // ignore: cast_nullable_to_non_nullable
              as AddSlotsResponseModel,
    ));
  }
}

/// @nodoc

class _$AddSlotsSuccessImpl implements _AddSlotsSuccess {
  const _$AddSlotsSuccessImpl(this.response);

  @override
  final AddSlotsResponseModel response;

  @override
  String toString() {
    return 'ScheduleState.addSlotsSuccess(response: $response)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddSlotsSuccessImpl &&
            (identical(other.response, response) ||
                other.response == response));
  }

  @override
  int get hashCode => Object.hash(runtimeType, response);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddSlotsSuccessImplCopyWith<_$AddSlotsSuccessImpl> get copyWith =>
      __$$AddSlotsSuccessImplCopyWithImpl<_$AddSlotsSuccessImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return addSlotsSuccess(response);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return addSlotsSuccess?.call(response);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (addSlotsSuccess != null) {
      return addSlotsSuccess(response);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return addSlotsSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return addSlotsSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (addSlotsSuccess != null) {
      return addSlotsSuccess(this);
    }
    return orElse();
  }
}

abstract class _AddSlotsSuccess implements ScheduleState {
  const factory _AddSlotsSuccess(final AddSlotsResponseModel response) =
      _$AddSlotsSuccessImpl;

  AddSlotsResponseModel get response;
  @JsonKey(ignore: true)
  _$$AddSlotsSuccessImplCopyWith<_$AddSlotsSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddSlotsErrorImplCopyWith<$Res> {
  factory _$$AddSlotsErrorImplCopyWith(
          _$AddSlotsErrorImpl value, $Res Function(_$AddSlotsErrorImpl) then) =
      __$$AddSlotsErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$AddSlotsErrorImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$AddSlotsErrorImpl>
    implements _$$AddSlotsErrorImplCopyWith<$Res> {
  __$$AddSlotsErrorImplCopyWithImpl(
      _$AddSlotsErrorImpl _value, $Res Function(_$AddSlotsErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$AddSlotsErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AddSlotsErrorImpl implements _AddSlotsError {
  const _$AddSlotsErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'ScheduleState.addSlotsError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddSlotsErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddSlotsErrorImplCopyWith<_$AddSlotsErrorImpl> get copyWith =>
      __$$AddSlotsErrorImplCopyWithImpl<_$AddSlotsErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return addSlotsError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return addSlotsError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (addSlotsError != null) {
      return addSlotsError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return addSlotsError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return addSlotsError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (addSlotsError != null) {
      return addSlotsError(this);
    }
    return orElse();
  }
}

abstract class _AddSlotsError implements ScheduleState {
  const factory _AddSlotsError({required final String message}) =
      _$AddSlotsErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$AddSlotsErrorImplCopyWith<_$AddSlotsErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteSlotLoadingImplCopyWith<$Res> {
  factory _$$DeleteSlotLoadingImplCopyWith(_$DeleteSlotLoadingImpl value,
          $Res Function(_$DeleteSlotLoadingImpl) then) =
      __$$DeleteSlotLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DeleteSlotLoadingImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$DeleteSlotLoadingImpl>
    implements _$$DeleteSlotLoadingImplCopyWith<$Res> {
  __$$DeleteSlotLoadingImplCopyWithImpl(_$DeleteSlotLoadingImpl _value,
      $Res Function(_$DeleteSlotLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$DeleteSlotLoadingImpl implements _DeleteSlotLoading {
  const _$DeleteSlotLoadingImpl();

  @override
  String toString() {
    return 'ScheduleState.deleteSlotLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DeleteSlotLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return deleteSlotLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return deleteSlotLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (deleteSlotLoading != null) {
      return deleteSlotLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return deleteSlotLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return deleteSlotLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (deleteSlotLoading != null) {
      return deleteSlotLoading(this);
    }
    return orElse();
  }
}

abstract class _DeleteSlotLoading implements ScheduleState {
  const factory _DeleteSlotLoading() = _$DeleteSlotLoadingImpl;
}

/// @nodoc
abstract class _$$DeleteSlotSuccessImplCopyWith<$Res> {
  factory _$$DeleteSlotSuccessImplCopyWith(_$DeleteSlotSuccessImpl value,
          $Res Function(_$DeleteSlotSuccessImpl) then) =
      __$$DeleteSlotSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$DeleteSlotSuccessImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$DeleteSlotSuccessImpl>
    implements _$$DeleteSlotSuccessImplCopyWith<$Res> {
  __$$DeleteSlotSuccessImplCopyWithImpl(_$DeleteSlotSuccessImpl _value,
      $Res Function(_$DeleteSlotSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$DeleteSlotSuccessImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeleteSlotSuccessImpl implements _DeleteSlotSuccess {
  const _$DeleteSlotSuccessImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'ScheduleState.deleteSlotSuccess(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteSlotSuccessImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteSlotSuccessImplCopyWith<_$DeleteSlotSuccessImpl> get copyWith =>
      __$$DeleteSlotSuccessImplCopyWithImpl<_$DeleteSlotSuccessImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return deleteSlotSuccess(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return deleteSlotSuccess?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (deleteSlotSuccess != null) {
      return deleteSlotSuccess(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return deleteSlotSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return deleteSlotSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (deleteSlotSuccess != null) {
      return deleteSlotSuccess(this);
    }
    return orElse();
  }
}

abstract class _DeleteSlotSuccess implements ScheduleState {
  const factory _DeleteSlotSuccess(final String message) =
      _$DeleteSlotSuccessImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$DeleteSlotSuccessImplCopyWith<_$DeleteSlotSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteSlotErrorImplCopyWith<$Res> {
  factory _$$DeleteSlotErrorImplCopyWith(_$DeleteSlotErrorImpl value,
          $Res Function(_$DeleteSlotErrorImpl) then) =
      __$$DeleteSlotErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$DeleteSlotErrorImplCopyWithImpl<$Res>
    extends _$ScheduleStateCopyWithImpl<$Res, _$DeleteSlotErrorImpl>
    implements _$$DeleteSlotErrorImplCopyWith<$Res> {
  __$$DeleteSlotErrorImplCopyWithImpl(
      _$DeleteSlotErrorImpl _value, $Res Function(_$DeleteSlotErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$DeleteSlotErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeleteSlotErrorImpl implements _DeleteSlotError {
  const _$DeleteSlotErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'ScheduleState.deleteSlotError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteSlotErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteSlotErrorImplCopyWith<_$DeleteSlotErrorImpl> get copyWith =>
      __$$DeleteSlotErrorImplCopyWithImpl<_$DeleteSlotErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getScheduleLoading,
    required TResult Function(List<ScheduleData> schedule) getScheduleSuccess,
    required TResult Function(String message) getScheduleError,
    required TResult Function() addSlotsLoading,
    required TResult Function(AddSlotsResponseModel response) addSlotsSuccess,
    required TResult Function(String message) addSlotsError,
    required TResult Function() deleteSlotLoading,
    required TResult Function(String message) deleteSlotSuccess,
    required TResult Function(String message) deleteSlotError,
  }) {
    return deleteSlotError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getScheduleLoading,
    TResult? Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult? Function(String message)? getScheduleError,
    TResult? Function()? addSlotsLoading,
    TResult? Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult? Function(String message)? addSlotsError,
    TResult? Function()? deleteSlotLoading,
    TResult? Function(String message)? deleteSlotSuccess,
    TResult? Function(String message)? deleteSlotError,
  }) {
    return deleteSlotError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getScheduleLoading,
    TResult Function(List<ScheduleData> schedule)? getScheduleSuccess,
    TResult Function(String message)? getScheduleError,
    TResult Function()? addSlotsLoading,
    TResult Function(AddSlotsResponseModel response)? addSlotsSuccess,
    TResult Function(String message)? addSlotsError,
    TResult Function()? deleteSlotLoading,
    TResult Function(String message)? deleteSlotSuccess,
    TResult Function(String message)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (deleteSlotError != null) {
      return deleteSlotError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_GetScheduleLoading value) getScheduleLoading,
    required TResult Function(_GetScheduleSuccess value) getScheduleSuccess,
    required TResult Function(_GetScheduleError value) getScheduleError,
    required TResult Function(_AddSlotsLoading value) addSlotsLoading,
    required TResult Function(_AddSlotsSuccess value) addSlotsSuccess,
    required TResult Function(_AddSlotsError value) addSlotsError,
    required TResult Function(_DeleteSlotLoading value) deleteSlotLoading,
    required TResult Function(_DeleteSlotSuccess value) deleteSlotSuccess,
    required TResult Function(_DeleteSlotError value) deleteSlotError,
  }) {
    return deleteSlotError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult? Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult? Function(_GetScheduleError value)? getScheduleError,
    TResult? Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult? Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult? Function(_AddSlotsError value)? addSlotsError,
    TResult? Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult? Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult? Function(_DeleteSlotError value)? deleteSlotError,
  }) {
    return deleteSlotError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_GetScheduleLoading value)? getScheduleLoading,
    TResult Function(_GetScheduleSuccess value)? getScheduleSuccess,
    TResult Function(_GetScheduleError value)? getScheduleError,
    TResult Function(_AddSlotsLoading value)? addSlotsLoading,
    TResult Function(_AddSlotsSuccess value)? addSlotsSuccess,
    TResult Function(_AddSlotsError value)? addSlotsError,
    TResult Function(_DeleteSlotLoading value)? deleteSlotLoading,
    TResult Function(_DeleteSlotSuccess value)? deleteSlotSuccess,
    TResult Function(_DeleteSlotError value)? deleteSlotError,
    required TResult orElse(),
  }) {
    if (deleteSlotError != null) {
      return deleteSlotError(this);
    }
    return orElse();
  }
}

abstract class _DeleteSlotError implements ScheduleState {
  const factory _DeleteSlotError({required final String message}) =
      _$DeleteSlotErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$DeleteSlotErrorImplCopyWith<_$DeleteSlotErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
