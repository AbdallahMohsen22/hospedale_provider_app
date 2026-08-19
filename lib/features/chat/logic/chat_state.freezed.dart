// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState()';
}


}

/// @nodoc
class $ChatStateCopyWith<$Res>  {
$ChatStateCopyWith(ChatState _, $Res Function(ChatState) __);
}


/// Adds pattern-matching-related methods to [ChatState].
extension ChatStatePatterns on ChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _GetChatsLoading value)?  getChatsLoading,TResult Function( _GetChatsSuccess value)?  getChatsSuccess,TResult Function( _GetChatsError value)?  getChatsError,TResult Function( _GetMessagesLoading value)?  getMessagesLoading,TResult Function( _GetMessagesSuccess value)?  getMessagesSuccess,TResult Function( _GetMessagesError value)?  getMessagesError,TResult Function( _SendMessageLoading value)?  sendMessageLoading,TResult Function( _SendMessageSuccess value)?  sendMessageSuccess,TResult Function( _SendMessageError value)?  sendMessageError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GetChatsLoading() when getChatsLoading != null:
return getChatsLoading(_that);case _GetChatsSuccess() when getChatsSuccess != null:
return getChatsSuccess(_that);case _GetChatsError() when getChatsError != null:
return getChatsError(_that);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading(_that);case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading(_that);case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _GetChatsLoading value)  getChatsLoading,required TResult Function( _GetChatsSuccess value)  getChatsSuccess,required TResult Function( _GetChatsError value)  getChatsError,required TResult Function( _GetMessagesLoading value)  getMessagesLoading,required TResult Function( _GetMessagesSuccess value)  getMessagesSuccess,required TResult Function( _GetMessagesError value)  getMessagesError,required TResult Function( _SendMessageLoading value)  sendMessageLoading,required TResult Function( _SendMessageSuccess value)  sendMessageSuccess,required TResult Function( _SendMessageError value)  sendMessageError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _GetChatsLoading():
return getChatsLoading(_that);case _GetChatsSuccess():
return getChatsSuccess(_that);case _GetChatsError():
return getChatsError(_that);case _GetMessagesLoading():
return getMessagesLoading(_that);case _GetMessagesSuccess():
return getMessagesSuccess(_that);case _GetMessagesError():
return getMessagesError(_that);case _SendMessageLoading():
return sendMessageLoading(_that);case _SendMessageSuccess():
return sendMessageSuccess(_that);case _SendMessageError():
return sendMessageError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _GetChatsLoading value)?  getChatsLoading,TResult? Function( _GetChatsSuccess value)?  getChatsSuccess,TResult? Function( _GetChatsError value)?  getChatsError,TResult? Function( _GetMessagesLoading value)?  getMessagesLoading,TResult? Function( _GetMessagesSuccess value)?  getMessagesSuccess,TResult? Function( _GetMessagesError value)?  getMessagesError,TResult? Function( _SendMessageLoading value)?  sendMessageLoading,TResult? Function( _SendMessageSuccess value)?  sendMessageSuccess,TResult? Function( _SendMessageError value)?  sendMessageError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GetChatsLoading() when getChatsLoading != null:
return getChatsLoading(_that);case _GetChatsSuccess() when getChatsSuccess != null:
return getChatsSuccess(_that);case _GetChatsError() when getChatsError != null:
return getChatsError(_that);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading(_that);case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading(_that);case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  getChatsLoading,TResult Function( List<ChatModel> chats)?  getChatsSuccess,TResult Function( String message)?  getChatsError,TResult Function()?  getMessagesLoading,TResult Function( List<MessageModel> messages)?  getMessagesSuccess,TResult Function( String message)?  getMessagesError,TResult Function()?  sendMessageLoading,TResult Function( MessageModel message)?  sendMessageSuccess,TResult Function( String message)?  sendMessageError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GetChatsLoading() when getChatsLoading != null:
return getChatsLoading();case _GetChatsSuccess() when getChatsSuccess != null:
return getChatsSuccess(_that.chats);case _GetChatsError() when getChatsError != null:
return getChatsError(_that.message);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading();case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that.messages);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that.message);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading();case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that.message);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  getChatsLoading,required TResult Function( List<ChatModel> chats)  getChatsSuccess,required TResult Function( String message)  getChatsError,required TResult Function()  getMessagesLoading,required TResult Function( List<MessageModel> messages)  getMessagesSuccess,required TResult Function( String message)  getMessagesError,required TResult Function()  sendMessageLoading,required TResult Function( MessageModel message)  sendMessageSuccess,required TResult Function( String message)  sendMessageError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _GetChatsLoading():
return getChatsLoading();case _GetChatsSuccess():
return getChatsSuccess(_that.chats);case _GetChatsError():
return getChatsError(_that.message);case _GetMessagesLoading():
return getMessagesLoading();case _GetMessagesSuccess():
return getMessagesSuccess(_that.messages);case _GetMessagesError():
return getMessagesError(_that.message);case _SendMessageLoading():
return sendMessageLoading();case _SendMessageSuccess():
return sendMessageSuccess(_that.message);case _SendMessageError():
return sendMessageError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  getChatsLoading,TResult? Function( List<ChatModel> chats)?  getChatsSuccess,TResult? Function( String message)?  getChatsError,TResult? Function()?  getMessagesLoading,TResult? Function( List<MessageModel> messages)?  getMessagesSuccess,TResult? Function( String message)?  getMessagesError,TResult? Function()?  sendMessageLoading,TResult? Function( MessageModel message)?  sendMessageSuccess,TResult? Function( String message)?  sendMessageError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GetChatsLoading() when getChatsLoading != null:
return getChatsLoading();case _GetChatsSuccess() when getChatsSuccess != null:
return getChatsSuccess(_that.chats);case _GetChatsError() when getChatsError != null:
return getChatsError(_that.message);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading();case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that.messages);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that.message);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading();case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that.message);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ChatState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.initial()';
}


}




/// @nodoc


class _GetChatsLoading implements ChatState {
  const _GetChatsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetChatsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.getChatsLoading()';
}


}




/// @nodoc


class _GetChatsSuccess implements ChatState {
  const _GetChatsSuccess(final  List<ChatModel> chats): _chats = chats;
  

 final  List<ChatModel> _chats;
 List<ChatModel> get chats {
  if (_chats is EqualUnmodifiableListView) return _chats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chats);
}


/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetChatsSuccessCopyWith<_GetChatsSuccess> get copyWith => __$GetChatsSuccessCopyWithImpl<_GetChatsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetChatsSuccess&&const DeepCollectionEquality().equals(other._chats, _chats));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chats));

@override
String toString() {
  return 'ChatState.getChatsSuccess(chats: $chats)';
}


}

/// @nodoc
abstract mixin class _$GetChatsSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$GetChatsSuccessCopyWith(_GetChatsSuccess value, $Res Function(_GetChatsSuccess) _then) = __$GetChatsSuccessCopyWithImpl;
@useResult
$Res call({
 List<ChatModel> chats
});




}
/// @nodoc
class __$GetChatsSuccessCopyWithImpl<$Res>
    implements _$GetChatsSuccessCopyWith<$Res> {
  __$GetChatsSuccessCopyWithImpl(this._self, this._then);

  final _GetChatsSuccess _self;
  final $Res Function(_GetChatsSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chats = null,}) {
  return _then(_GetChatsSuccess(
null == chats ? _self._chats : chats // ignore: cast_nullable_to_non_nullable
as List<ChatModel>,
  ));
}


}

/// @nodoc


class _GetChatsError implements ChatState {
  const _GetChatsError(this.message);
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetChatsErrorCopyWith<_GetChatsError> get copyWith => __$GetChatsErrorCopyWithImpl<_GetChatsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetChatsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.getChatsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetChatsErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$GetChatsErrorCopyWith(_GetChatsError value, $Res Function(_GetChatsError) _then) = __$GetChatsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetChatsErrorCopyWithImpl<$Res>
    implements _$GetChatsErrorCopyWith<$Res> {
  __$GetChatsErrorCopyWithImpl(this._self, this._then);

  final _GetChatsError _self;
  final $Res Function(_GetChatsError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetChatsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetMessagesLoading implements ChatState {
  const _GetMessagesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMessagesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.getMessagesLoading()';
}


}




/// @nodoc


class _GetMessagesSuccess implements ChatState {
  const _GetMessagesSuccess(final  List<MessageModel> messages): _messages = messages;
  

 final  List<MessageModel> _messages;
 List<MessageModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetMessagesSuccessCopyWith<_GetMessagesSuccess> get copyWith => __$GetMessagesSuccessCopyWithImpl<_GetMessagesSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMessagesSuccess&&const DeepCollectionEquality().equals(other._messages, _messages));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages));

@override
String toString() {
  return 'ChatState.getMessagesSuccess(messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$GetMessagesSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$GetMessagesSuccessCopyWith(_GetMessagesSuccess value, $Res Function(_GetMessagesSuccess) _then) = __$GetMessagesSuccessCopyWithImpl;
@useResult
$Res call({
 List<MessageModel> messages
});




}
/// @nodoc
class __$GetMessagesSuccessCopyWithImpl<$Res>
    implements _$GetMessagesSuccessCopyWith<$Res> {
  __$GetMessagesSuccessCopyWithImpl(this._self, this._then);

  final _GetMessagesSuccess _self;
  final $Res Function(_GetMessagesSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messages = null,}) {
  return _then(_GetMessagesSuccess(
null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageModel>,
  ));
}


}

/// @nodoc


class _GetMessagesError implements ChatState {
  const _GetMessagesError(this.message);
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetMessagesErrorCopyWith<_GetMessagesError> get copyWith => __$GetMessagesErrorCopyWithImpl<_GetMessagesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMessagesError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.getMessagesError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetMessagesErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$GetMessagesErrorCopyWith(_GetMessagesError value, $Res Function(_GetMessagesError) _then) = __$GetMessagesErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetMessagesErrorCopyWithImpl<$Res>
    implements _$GetMessagesErrorCopyWith<$Res> {
  __$GetMessagesErrorCopyWithImpl(this._self, this._then);

  final _GetMessagesError _self;
  final $Res Function(_GetMessagesError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetMessagesError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendMessageLoading implements ChatState {
  const _SendMessageLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.sendMessageLoading()';
}


}




/// @nodoc


class _SendMessageSuccess implements ChatState {
  const _SendMessageSuccess(this.message);
  

 final  MessageModel message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageSuccessCopyWith<_SendMessageSuccess> get copyWith => __$SendMessageSuccessCopyWithImpl<_SendMessageSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.sendMessageSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendMessageSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$SendMessageSuccessCopyWith(_SendMessageSuccess value, $Res Function(_SendMessageSuccess) _then) = __$SendMessageSuccessCopyWithImpl;
@useResult
$Res call({
 MessageModel message
});




}
/// @nodoc
class __$SendMessageSuccessCopyWithImpl<$Res>
    implements _$SendMessageSuccessCopyWith<$Res> {
  __$SendMessageSuccessCopyWithImpl(this._self, this._then);

  final _SendMessageSuccess _self;
  final $Res Function(_SendMessageSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendMessageSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageModel,
  ));
}


}

/// @nodoc


class _SendMessageError implements ChatState {
  const _SendMessageError(this.message);
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageErrorCopyWith<_SendMessageError> get copyWith => __$SendMessageErrorCopyWithImpl<_SendMessageError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.sendMessageError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendMessageErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$SendMessageErrorCopyWith(_SendMessageError value, $Res Function(_SendMessageError) _then) = __$SendMessageErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SendMessageErrorCopyWithImpl<$Res>
    implements _$SendMessageErrorCopyWith<$Res> {
  __$SendMessageErrorCopyWithImpl(this._self, this._then);

  final _SendMessageError _self;
  final $Res Function(_SendMessageError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendMessageError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
