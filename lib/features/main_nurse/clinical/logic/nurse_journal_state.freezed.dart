// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nurse_journal_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NurseJournalState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NurseJournalState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseJournalState()';
}


}

/// @nodoc
class $NurseJournalStateCopyWith<$Res>  {
$NurseJournalStateCopyWith(NurseJournalState _, $Res Function(NurseJournalState) __);
}


/// Adds pattern-matching-related methods to [NurseJournalState].
extension NurseJournalStatePatterns on NurseJournalState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _FiltersSuccess value)?  filtersSuccess,TResult Function( _FiltersError value)?  filtersError,TResult Function( _SearchLoading value)?  searchLoading,TResult Function( _SearchSuccess value)?  searchSuccess,TResult Function( _SearchError value)?  searchError,TResult Function( _DetailLoading value)?  detailLoading,TResult Function( _DetailSuccess value)?  detailSuccess,TResult Function( _DetailError value)?  detailError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FiltersSuccess() when filtersSuccess != null:
return filtersSuccess(_that);case _FiltersError() when filtersError != null:
return filtersError(_that);case _SearchLoading() when searchLoading != null:
return searchLoading(_that);case _SearchSuccess() when searchSuccess != null:
return searchSuccess(_that);case _SearchError() when searchError != null:
return searchError(_that);case _DetailLoading() when detailLoading != null:
return detailLoading(_that);case _DetailSuccess() when detailSuccess != null:
return detailSuccess(_that);case _DetailError() when detailError != null:
return detailError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _FiltersSuccess value)  filtersSuccess,required TResult Function( _FiltersError value)  filtersError,required TResult Function( _SearchLoading value)  searchLoading,required TResult Function( _SearchSuccess value)  searchSuccess,required TResult Function( _SearchError value)  searchError,required TResult Function( _DetailLoading value)  detailLoading,required TResult Function( _DetailSuccess value)  detailSuccess,required TResult Function( _DetailError value)  detailError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _FiltersSuccess():
return filtersSuccess(_that);case _FiltersError():
return filtersError(_that);case _SearchLoading():
return searchLoading(_that);case _SearchSuccess():
return searchSuccess(_that);case _SearchError():
return searchError(_that);case _DetailLoading():
return detailLoading(_that);case _DetailSuccess():
return detailSuccess(_that);case _DetailError():
return detailError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _FiltersSuccess value)?  filtersSuccess,TResult? Function( _FiltersError value)?  filtersError,TResult? Function( _SearchLoading value)?  searchLoading,TResult? Function( _SearchSuccess value)?  searchSuccess,TResult? Function( _SearchError value)?  searchError,TResult? Function( _DetailLoading value)?  detailLoading,TResult? Function( _DetailSuccess value)?  detailSuccess,TResult? Function( _DetailError value)?  detailError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _FiltersSuccess() when filtersSuccess != null:
return filtersSuccess(_that);case _FiltersError() when filtersError != null:
return filtersError(_that);case _SearchLoading() when searchLoading != null:
return searchLoading(_that);case _SearchSuccess() when searchSuccess != null:
return searchSuccess(_that);case _SearchError() when searchError != null:
return searchError(_that);case _DetailLoading() when detailLoading != null:
return detailLoading(_that);case _DetailSuccess() when detailSuccess != null:
return detailSuccess(_that);case _DetailError() when detailError != null:
return detailError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( NurseJournalFiltersData filters)?  filtersSuccess,TResult Function( String message)?  filtersError,TResult Function()?  searchLoading,TResult Function( List<NurseJournalItem> journals)?  searchSuccess,TResult Function( String message)?  searchError,TResult Function()?  detailLoading,TResult Function( NurseJournalDetailData journal)?  detailSuccess,TResult Function( String message)?  detailError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FiltersSuccess() when filtersSuccess != null:
return filtersSuccess(_that.filters);case _FiltersError() when filtersError != null:
return filtersError(_that.message);case _SearchLoading() when searchLoading != null:
return searchLoading();case _SearchSuccess() when searchSuccess != null:
return searchSuccess(_that.journals);case _SearchError() when searchError != null:
return searchError(_that.message);case _DetailLoading() when detailLoading != null:
return detailLoading();case _DetailSuccess() when detailSuccess != null:
return detailSuccess(_that.journal);case _DetailError() when detailError != null:
return detailError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( NurseJournalFiltersData filters)  filtersSuccess,required TResult Function( String message)  filtersError,required TResult Function()  searchLoading,required TResult Function( List<NurseJournalItem> journals)  searchSuccess,required TResult Function( String message)  searchError,required TResult Function()  detailLoading,required TResult Function( NurseJournalDetailData journal)  detailSuccess,required TResult Function( String message)  detailError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _FiltersSuccess():
return filtersSuccess(_that.filters);case _FiltersError():
return filtersError(_that.message);case _SearchLoading():
return searchLoading();case _SearchSuccess():
return searchSuccess(_that.journals);case _SearchError():
return searchError(_that.message);case _DetailLoading():
return detailLoading();case _DetailSuccess():
return detailSuccess(_that.journal);case _DetailError():
return detailError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( NurseJournalFiltersData filters)?  filtersSuccess,TResult? Function( String message)?  filtersError,TResult? Function()?  searchLoading,TResult? Function( List<NurseJournalItem> journals)?  searchSuccess,TResult? Function( String message)?  searchError,TResult? Function()?  detailLoading,TResult? Function( NurseJournalDetailData journal)?  detailSuccess,TResult? Function( String message)?  detailError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _FiltersSuccess() when filtersSuccess != null:
return filtersSuccess(_that.filters);case _FiltersError() when filtersError != null:
return filtersError(_that.message);case _SearchLoading() when searchLoading != null:
return searchLoading();case _SearchSuccess() when searchSuccess != null:
return searchSuccess(_that.journals);case _SearchError() when searchError != null:
return searchError(_that.message);case _DetailLoading() when detailLoading != null:
return detailLoading();case _DetailSuccess() when detailSuccess != null:
return detailSuccess(_that.journal);case _DetailError() when detailError != null:
return detailError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NurseJournalState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseJournalState.initial()';
}


}




/// @nodoc


class _FiltersSuccess implements NurseJournalState {
  const _FiltersSuccess(this.filters);
  

 final  NurseJournalFiltersData filters;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FiltersSuccessCopyWith<_FiltersSuccess> get copyWith => __$FiltersSuccessCopyWithImpl<_FiltersSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FiltersSuccess&&(identical(other.filters, filters) || other.filters == filters));
}


@override
int get hashCode => Object.hash(runtimeType,filters);

@override
String toString() {
  return 'NurseJournalState.filtersSuccess(filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$FiltersSuccessCopyWith<$Res> implements $NurseJournalStateCopyWith<$Res> {
  factory _$FiltersSuccessCopyWith(_FiltersSuccess value, $Res Function(_FiltersSuccess) _then) = __$FiltersSuccessCopyWithImpl;
@useResult
$Res call({
 NurseJournalFiltersData filters
});




}
/// @nodoc
class __$FiltersSuccessCopyWithImpl<$Res>
    implements _$FiltersSuccessCopyWith<$Res> {
  __$FiltersSuccessCopyWithImpl(this._self, this._then);

  final _FiltersSuccess _self;
  final $Res Function(_FiltersSuccess) _then;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filters = null,}) {
  return _then(_FiltersSuccess(
null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as NurseJournalFiltersData,
  ));
}


}

/// @nodoc


class _FiltersError implements NurseJournalState {
  const _FiltersError(this.message);
  

 final  String message;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FiltersErrorCopyWith<_FiltersError> get copyWith => __$FiltersErrorCopyWithImpl<_FiltersError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FiltersError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NurseJournalState.filtersError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FiltersErrorCopyWith<$Res> implements $NurseJournalStateCopyWith<$Res> {
  factory _$FiltersErrorCopyWith(_FiltersError value, $Res Function(_FiltersError) _then) = __$FiltersErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FiltersErrorCopyWithImpl<$Res>
    implements _$FiltersErrorCopyWith<$Res> {
  __$FiltersErrorCopyWithImpl(this._self, this._then);

  final _FiltersError _self;
  final $Res Function(_FiltersError) _then;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_FiltersError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SearchLoading implements NurseJournalState {
  const _SearchLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseJournalState.searchLoading()';
}


}




/// @nodoc


class _SearchSuccess implements NurseJournalState {
  const _SearchSuccess(final  List<NurseJournalItem> journals): _journals = journals;
  

 final  List<NurseJournalItem> _journals;
 List<NurseJournalItem> get journals {
  if (_journals is EqualUnmodifiableListView) return _journals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_journals);
}


/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchSuccessCopyWith<_SearchSuccess> get copyWith => __$SearchSuccessCopyWithImpl<_SearchSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchSuccess&&const DeepCollectionEquality().equals(other._journals, _journals));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_journals));

@override
String toString() {
  return 'NurseJournalState.searchSuccess(journals: $journals)';
}


}

/// @nodoc
abstract mixin class _$SearchSuccessCopyWith<$Res> implements $NurseJournalStateCopyWith<$Res> {
  factory _$SearchSuccessCopyWith(_SearchSuccess value, $Res Function(_SearchSuccess) _then) = __$SearchSuccessCopyWithImpl;
@useResult
$Res call({
 List<NurseJournalItem> journals
});




}
/// @nodoc
class __$SearchSuccessCopyWithImpl<$Res>
    implements _$SearchSuccessCopyWith<$Res> {
  __$SearchSuccessCopyWithImpl(this._self, this._then);

  final _SearchSuccess _self;
  final $Res Function(_SearchSuccess) _then;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? journals = null,}) {
  return _then(_SearchSuccess(
null == journals ? _self._journals : journals // ignore: cast_nullable_to_non_nullable
as List<NurseJournalItem>,
  ));
}


}

/// @nodoc


class _SearchError implements NurseJournalState {
  const _SearchError(this.message);
  

 final  String message;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchErrorCopyWith<_SearchError> get copyWith => __$SearchErrorCopyWithImpl<_SearchError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NurseJournalState.searchError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SearchErrorCopyWith<$Res> implements $NurseJournalStateCopyWith<$Res> {
  factory _$SearchErrorCopyWith(_SearchError value, $Res Function(_SearchError) _then) = __$SearchErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SearchErrorCopyWithImpl<$Res>
    implements _$SearchErrorCopyWith<$Res> {
  __$SearchErrorCopyWithImpl(this._self, this._then);

  final _SearchError _self;
  final $Res Function(_SearchError) _then;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SearchError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DetailLoading implements NurseJournalState {
  const _DetailLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NurseJournalState.detailLoading()';
}


}




/// @nodoc


class _DetailSuccess implements NurseJournalState {
  const _DetailSuccess(this.journal);
  

 final  NurseJournalDetailData journal;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailSuccessCopyWith<_DetailSuccess> get copyWith => __$DetailSuccessCopyWithImpl<_DetailSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailSuccess&&(identical(other.journal, journal) || other.journal == journal));
}


@override
int get hashCode => Object.hash(runtimeType,journal);

@override
String toString() {
  return 'NurseJournalState.detailSuccess(journal: $journal)';
}


}

/// @nodoc
abstract mixin class _$DetailSuccessCopyWith<$Res> implements $NurseJournalStateCopyWith<$Res> {
  factory _$DetailSuccessCopyWith(_DetailSuccess value, $Res Function(_DetailSuccess) _then) = __$DetailSuccessCopyWithImpl;
@useResult
$Res call({
 NurseJournalDetailData journal
});




}
/// @nodoc
class __$DetailSuccessCopyWithImpl<$Res>
    implements _$DetailSuccessCopyWith<$Res> {
  __$DetailSuccessCopyWithImpl(this._self, this._then);

  final _DetailSuccess _self;
  final $Res Function(_DetailSuccess) _then;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? journal = null,}) {
  return _then(_DetailSuccess(
null == journal ? _self.journal : journal // ignore: cast_nullable_to_non_nullable
as NurseJournalDetailData,
  ));
}


}

/// @nodoc


class _DetailError implements NurseJournalState {
  const _DetailError(this.message);
  

 final  String message;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailErrorCopyWith<_DetailError> get copyWith => __$DetailErrorCopyWithImpl<_DetailError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NurseJournalState.detailError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DetailErrorCopyWith<$Res> implements $NurseJournalStateCopyWith<$Res> {
  factory _$DetailErrorCopyWith(_DetailError value, $Res Function(_DetailError) _then) = __$DetailErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DetailErrorCopyWithImpl<$Res>
    implements _$DetailErrorCopyWith<$Res> {
  __$DetailErrorCopyWithImpl(this._self, this._then);

  final _DetailError _self;
  final $Res Function(_DetailError) _then;

/// Create a copy of NurseJournalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DetailError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
