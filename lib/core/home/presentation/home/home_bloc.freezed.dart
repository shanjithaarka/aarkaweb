// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitEvent value)?  init,TResult Function( ResumeVideoEvent value)?  resumeVideo,TResult Function( AddUserMessageEvent value)?  addUserMessage,TResult Function( AddAIMessageEvent value)?  addAIMessage,TResult Function( SetChatTypingEvent value)?  setChatTyping,TResult Function( SetAIServiceOnErrorEvent value)?  setAIServiceOnError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init(_that);case ResumeVideoEvent() when resumeVideo != null:
return resumeVideo(_that);case AddUserMessageEvent() when addUserMessage != null:
return addUserMessage(_that);case AddAIMessageEvent() when addAIMessage != null:
return addAIMessage(_that);case SetChatTypingEvent() when setChatTyping != null:
return setChatTyping(_that);case SetAIServiceOnErrorEvent() when setAIServiceOnError != null:
return setAIServiceOnError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitEvent value)  init,required TResult Function( ResumeVideoEvent value)  resumeVideo,required TResult Function( AddUserMessageEvent value)  addUserMessage,required TResult Function( AddAIMessageEvent value)  addAIMessage,required TResult Function( SetChatTypingEvent value)  setChatTyping,required TResult Function( SetAIServiceOnErrorEvent value)  setAIServiceOnError,}){
final _that = this;
switch (_that) {
case InitEvent():
return init(_that);case ResumeVideoEvent():
return resumeVideo(_that);case AddUserMessageEvent():
return addUserMessage(_that);case AddAIMessageEvent():
return addAIMessage(_that);case SetChatTypingEvent():
return setChatTyping(_that);case SetAIServiceOnErrorEvent():
return setAIServiceOnError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitEvent value)?  init,TResult? Function( ResumeVideoEvent value)?  resumeVideo,TResult? Function( AddUserMessageEvent value)?  addUserMessage,TResult? Function( AddAIMessageEvent value)?  addAIMessage,TResult? Function( SetChatTypingEvent value)?  setChatTyping,TResult? Function( SetAIServiceOnErrorEvent value)?  setAIServiceOnError,}){
final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init(_that);case ResumeVideoEvent() when resumeVideo != null:
return resumeVideo(_that);case AddUserMessageEvent() when addUserMessage != null:
return addUserMessage(_that);case AddAIMessageEvent() when addAIMessage != null:
return addAIMessage(_that);case SetChatTypingEvent() when setChatTyping != null:
return setChatTyping(_that);case SetAIServiceOnErrorEvent() when setAIServiceOnError != null:
return setAIServiceOnError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function()?  resumeVideo,TResult Function( String message)?  addUserMessage,TResult Function( String message)?  addAIMessage,TResult Function( bool isTyping)?  setChatTyping,TResult Function( bool isError)?  setAIServiceOnError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init();case ResumeVideoEvent() when resumeVideo != null:
return resumeVideo();case AddUserMessageEvent() when addUserMessage != null:
return addUserMessage(_that.message);case AddAIMessageEvent() when addAIMessage != null:
return addAIMessage(_that.message);case SetChatTypingEvent() when setChatTyping != null:
return setChatTyping(_that.isTyping);case SetAIServiceOnErrorEvent() when setAIServiceOnError != null:
return setAIServiceOnError(_that.isError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function()  resumeVideo,required TResult Function( String message)  addUserMessage,required TResult Function( String message)  addAIMessage,required TResult Function( bool isTyping)  setChatTyping,required TResult Function( bool isError)  setAIServiceOnError,}) {final _that = this;
switch (_that) {
case InitEvent():
return init();case ResumeVideoEvent():
return resumeVideo();case AddUserMessageEvent():
return addUserMessage(_that.message);case AddAIMessageEvent():
return addAIMessage(_that.message);case SetChatTypingEvent():
return setChatTyping(_that.isTyping);case SetAIServiceOnErrorEvent():
return setAIServiceOnError(_that.isError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function()?  resumeVideo,TResult? Function( String message)?  addUserMessage,TResult? Function( String message)?  addAIMessage,TResult? Function( bool isTyping)?  setChatTyping,TResult? Function( bool isError)?  setAIServiceOnError,}) {final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init();case ResumeVideoEvent() when resumeVideo != null:
return resumeVideo();case AddUserMessageEvent() when addUserMessage != null:
return addUserMessage(_that.message);case AddAIMessageEvent() when addAIMessage != null:
return addAIMessage(_that.message);case SetChatTypingEvent() when setChatTyping != null:
return setChatTyping(_that.isTyping);case SetAIServiceOnErrorEvent() when setAIServiceOnError != null:
return setAIServiceOnError(_that.isError);case _:
  return null;

}
}

}

/// @nodoc


class InitEvent with DiagnosticableTreeMixin implements HomeEvent {
  const InitEvent();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent.init'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent.init()';
}


}




/// @nodoc


class ResumeVideoEvent with DiagnosticableTreeMixin implements HomeEvent {
  const ResumeVideoEvent();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent.resumeVideo'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeVideoEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent.resumeVideo()';
}


}




/// @nodoc


class AddUserMessageEvent with DiagnosticableTreeMixin implements HomeEvent {
  const AddUserMessageEvent(this.message);
  

 final  String message;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddUserMessageEventCopyWith<AddUserMessageEvent> get copyWith => _$AddUserMessageEventCopyWithImpl<AddUserMessageEvent>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent.addUserMessage'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUserMessageEvent&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent.addUserMessage(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddUserMessageEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $AddUserMessageEventCopyWith(AddUserMessageEvent value, $Res Function(AddUserMessageEvent) _then) = _$AddUserMessageEventCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddUserMessageEventCopyWithImpl<$Res>
    implements $AddUserMessageEventCopyWith<$Res> {
  _$AddUserMessageEventCopyWithImpl(this._self, this._then);

  final AddUserMessageEvent _self;
  final $Res Function(AddUserMessageEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddUserMessageEvent(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddAIMessageEvent with DiagnosticableTreeMixin implements HomeEvent {
  const AddAIMessageEvent(this.message);
  

 final  String message;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddAIMessageEventCopyWith<AddAIMessageEvent> get copyWith => _$AddAIMessageEventCopyWithImpl<AddAIMessageEvent>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent.addAIMessage'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddAIMessageEvent&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent.addAIMessage(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddAIMessageEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $AddAIMessageEventCopyWith(AddAIMessageEvent value, $Res Function(AddAIMessageEvent) _then) = _$AddAIMessageEventCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddAIMessageEventCopyWithImpl<$Res>
    implements $AddAIMessageEventCopyWith<$Res> {
  _$AddAIMessageEventCopyWithImpl(this._self, this._then);

  final AddAIMessageEvent _self;
  final $Res Function(AddAIMessageEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddAIMessageEvent(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SetChatTypingEvent with DiagnosticableTreeMixin implements HomeEvent {
  const SetChatTypingEvent(this.isTyping);
  

 final  bool isTyping;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetChatTypingEventCopyWith<SetChatTypingEvent> get copyWith => _$SetChatTypingEventCopyWithImpl<SetChatTypingEvent>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent.setChatTyping'))
    ..add(DiagnosticsProperty('isTyping', isTyping));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetChatTypingEvent&&(identical(other.isTyping, isTyping) || other.isTyping == isTyping));
}


@override
int get hashCode => Object.hash(runtimeType,isTyping);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent.setChatTyping(isTyping: $isTyping)';
}


}

/// @nodoc
abstract mixin class $SetChatTypingEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $SetChatTypingEventCopyWith(SetChatTypingEvent value, $Res Function(SetChatTypingEvent) _then) = _$SetChatTypingEventCopyWithImpl;
@useResult
$Res call({
 bool isTyping
});




}
/// @nodoc
class _$SetChatTypingEventCopyWithImpl<$Res>
    implements $SetChatTypingEventCopyWith<$Res> {
  _$SetChatTypingEventCopyWithImpl(this._self, this._then);

  final SetChatTypingEvent _self;
  final $Res Function(SetChatTypingEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isTyping = null,}) {
  return _then(SetChatTypingEvent(
null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SetAIServiceOnErrorEvent with DiagnosticableTreeMixin implements HomeEvent {
  const SetAIServiceOnErrorEvent(this.isError);
  

 final  bool isError;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetAIServiceOnErrorEventCopyWith<SetAIServiceOnErrorEvent> get copyWith => _$SetAIServiceOnErrorEventCopyWithImpl<SetAIServiceOnErrorEvent>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeEvent.setAIServiceOnError'))
    ..add(DiagnosticsProperty('isError', isError));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetAIServiceOnErrorEvent&&(identical(other.isError, isError) || other.isError == isError));
}


@override
int get hashCode => Object.hash(runtimeType,isError);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeEvent.setAIServiceOnError(isError: $isError)';
}


}

/// @nodoc
abstract mixin class $SetAIServiceOnErrorEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $SetAIServiceOnErrorEventCopyWith(SetAIServiceOnErrorEvent value, $Res Function(SetAIServiceOnErrorEvent) _then) = _$SetAIServiceOnErrorEventCopyWithImpl;
@useResult
$Res call({
 bool isError
});




}
/// @nodoc
class _$SetAIServiceOnErrorEventCopyWithImpl<$Res>
    implements $SetAIServiceOnErrorEventCopyWith<$Res> {
  _$SetAIServiceOnErrorEventCopyWithImpl(this._self, this._then);

  final SetAIServiceOnErrorEvent _self;
  final $Res Function(SetAIServiceOnErrorEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isError = null,}) {
  return _then(SetAIServiceOnErrorEvent(
null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$HomeState implements DiagnosticableTreeMixin {

 bool get isDarkMode; bool get isVideoInitialized; html.VideoElement? get videoElement; bool get isChatTyping; List<Map<MessageSender, String>> get chatMessages; bool get aiServiceOnError; String? get chatSessionId; VideoPlayerController? get videoPlayerController;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeState'))
    ..add(DiagnosticsProperty('isDarkMode', isDarkMode))..add(DiagnosticsProperty('isVideoInitialized', isVideoInitialized))..add(DiagnosticsProperty('videoElement', videoElement))..add(DiagnosticsProperty('isChatTyping', isChatTyping))..add(DiagnosticsProperty('chatMessages', chatMessages))..add(DiagnosticsProperty('aiServiceOnError', aiServiceOnError))..add(DiagnosticsProperty('chatSessionId', chatSessionId))..add(DiagnosticsProperty('videoPlayerController', videoPlayerController));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.isVideoInitialized, isVideoInitialized) || other.isVideoInitialized == isVideoInitialized)&&(identical(other.videoElement, videoElement) || other.videoElement == videoElement)&&(identical(other.isChatTyping, isChatTyping) || other.isChatTyping == isChatTyping)&&const DeepCollectionEquality().equals(other.chatMessages, chatMessages)&&(identical(other.aiServiceOnError, aiServiceOnError) || other.aiServiceOnError == aiServiceOnError)&&(identical(other.chatSessionId, chatSessionId) || other.chatSessionId == chatSessionId)&&(identical(other.videoPlayerController, videoPlayerController) || other.videoPlayerController == videoPlayerController));
}


@override
int get hashCode => Object.hash(runtimeType,isDarkMode,isVideoInitialized,videoElement,isChatTyping,const DeepCollectionEquality().hash(chatMessages),aiServiceOnError,chatSessionId,videoPlayerController);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeState(isDarkMode: $isDarkMode, isVideoInitialized: $isVideoInitialized, videoElement: $videoElement, isChatTyping: $isChatTyping, chatMessages: $chatMessages, aiServiceOnError: $aiServiceOnError, chatSessionId: $chatSessionId, videoPlayerController: $videoPlayerController)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 bool isDarkMode, bool isVideoInitialized, html.VideoElement? videoElement, bool isChatTyping, List<Map<MessageSender, String>> chatMessages, bool aiServiceOnError, String? chatSessionId, VideoPlayerController? videoPlayerController
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isDarkMode = null,Object? isVideoInitialized = null,Object? videoElement = freezed,Object? isChatTyping = null,Object? chatMessages = null,Object? aiServiceOnError = null,Object? chatSessionId = freezed,Object? videoPlayerController = freezed,}) {
  return _then(_self.copyWith(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,isVideoInitialized: null == isVideoInitialized ? _self.isVideoInitialized : isVideoInitialized // ignore: cast_nullable_to_non_nullable
as bool,videoElement: freezed == videoElement ? _self.videoElement : videoElement // ignore: cast_nullable_to_non_nullable
as html.VideoElement?,isChatTyping: null == isChatTyping ? _self.isChatTyping : isChatTyping // ignore: cast_nullable_to_non_nullable
as bool,chatMessages: null == chatMessages ? _self.chatMessages : chatMessages // ignore: cast_nullable_to_non_nullable
as List<Map<MessageSender, String>>,aiServiceOnError: null == aiServiceOnError ? _self.aiServiceOnError : aiServiceOnError // ignore: cast_nullable_to_non_nullable
as bool,chatSessionId: freezed == chatSessionId ? _self.chatSessionId : chatSessionId // ignore: cast_nullable_to_non_nullable
as String?,videoPlayerController: freezed == videoPlayerController ? _self.videoPlayerController : videoPlayerController // ignore: cast_nullable_to_non_nullable
as VideoPlayerController?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isDarkMode,  bool isVideoInitialized,  html.VideoElement? videoElement,  bool isChatTyping,  List<Map<MessageSender, String>> chatMessages,  bool aiServiceOnError,  String? chatSessionId,  VideoPlayerController? videoPlayerController)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.isDarkMode,_that.isVideoInitialized,_that.videoElement,_that.isChatTyping,_that.chatMessages,_that.aiServiceOnError,_that.chatSessionId,_that.videoPlayerController);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isDarkMode,  bool isVideoInitialized,  html.VideoElement? videoElement,  bool isChatTyping,  List<Map<MessageSender, String>> chatMessages,  bool aiServiceOnError,  String? chatSessionId,  VideoPlayerController? videoPlayerController)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.isDarkMode,_that.isVideoInitialized,_that.videoElement,_that.isChatTyping,_that.chatMessages,_that.aiServiceOnError,_that.chatSessionId,_that.videoPlayerController);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isDarkMode,  bool isVideoInitialized,  html.VideoElement? videoElement,  bool isChatTyping,  List<Map<MessageSender, String>> chatMessages,  bool aiServiceOnError,  String? chatSessionId,  VideoPlayerController? videoPlayerController)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.isDarkMode,_that.isVideoInitialized,_that.videoElement,_that.isChatTyping,_that.chatMessages,_that.aiServiceOnError,_that.chatSessionId,_that.videoPlayerController);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState with DiagnosticableTreeMixin implements HomeState {
  const _HomeState({this.isDarkMode = false, this.isVideoInitialized = false, this.videoElement = null, this.isChatTyping = false, final  List<Map<MessageSender, String>> chatMessages = const [{MessageSender.aarkaAI : "Hello! How can I assist you today?"}], this.aiServiceOnError = false, this.chatSessionId = null, this.videoPlayerController = null}): _chatMessages = chatMessages;
  

@override@JsonKey() final  bool isDarkMode;
@override@JsonKey() final  bool isVideoInitialized;
@override@JsonKey() final  html.VideoElement? videoElement;
@override@JsonKey() final  bool isChatTyping;
 final  List<Map<MessageSender, String>> _chatMessages;
@override@JsonKey() List<Map<MessageSender, String>> get chatMessages {
  if (_chatMessages is EqualUnmodifiableListView) return _chatMessages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chatMessages);
}

@override@JsonKey() final  bool aiServiceOnError;
@override@JsonKey() final  String? chatSessionId;
@override@JsonKey() final  VideoPlayerController? videoPlayerController;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeState'))
    ..add(DiagnosticsProperty('isDarkMode', isDarkMode))..add(DiagnosticsProperty('isVideoInitialized', isVideoInitialized))..add(DiagnosticsProperty('videoElement', videoElement))..add(DiagnosticsProperty('isChatTyping', isChatTyping))..add(DiagnosticsProperty('chatMessages', chatMessages))..add(DiagnosticsProperty('aiServiceOnError', aiServiceOnError))..add(DiagnosticsProperty('chatSessionId', chatSessionId))..add(DiagnosticsProperty('videoPlayerController', videoPlayerController));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.isVideoInitialized, isVideoInitialized) || other.isVideoInitialized == isVideoInitialized)&&(identical(other.videoElement, videoElement) || other.videoElement == videoElement)&&(identical(other.isChatTyping, isChatTyping) || other.isChatTyping == isChatTyping)&&const DeepCollectionEquality().equals(other._chatMessages, _chatMessages)&&(identical(other.aiServiceOnError, aiServiceOnError) || other.aiServiceOnError == aiServiceOnError)&&(identical(other.chatSessionId, chatSessionId) || other.chatSessionId == chatSessionId)&&(identical(other.videoPlayerController, videoPlayerController) || other.videoPlayerController == videoPlayerController));
}


@override
int get hashCode => Object.hash(runtimeType,isDarkMode,isVideoInitialized,videoElement,isChatTyping,const DeepCollectionEquality().hash(_chatMessages),aiServiceOnError,chatSessionId,videoPlayerController);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeState(isDarkMode: $isDarkMode, isVideoInitialized: $isVideoInitialized, videoElement: $videoElement, isChatTyping: $isChatTyping, chatMessages: $chatMessages, aiServiceOnError: $aiServiceOnError, chatSessionId: $chatSessionId, videoPlayerController: $videoPlayerController)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 bool isDarkMode, bool isVideoInitialized, html.VideoElement? videoElement, bool isChatTyping, List<Map<MessageSender, String>> chatMessages, bool aiServiceOnError, String? chatSessionId, VideoPlayerController? videoPlayerController
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isDarkMode = null,Object? isVideoInitialized = null,Object? videoElement = freezed,Object? isChatTyping = null,Object? chatMessages = null,Object? aiServiceOnError = null,Object? chatSessionId = freezed,Object? videoPlayerController = freezed,}) {
  return _then(_HomeState(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,isVideoInitialized: null == isVideoInitialized ? _self.isVideoInitialized : isVideoInitialized // ignore: cast_nullable_to_non_nullable
as bool,videoElement: freezed == videoElement ? _self.videoElement : videoElement // ignore: cast_nullable_to_non_nullable
as html.VideoElement?,isChatTyping: null == isChatTyping ? _self.isChatTyping : isChatTyping // ignore: cast_nullable_to_non_nullable
as bool,chatMessages: null == chatMessages ? _self._chatMessages : chatMessages // ignore: cast_nullable_to_non_nullable
as List<Map<MessageSender, String>>,aiServiceOnError: null == aiServiceOnError ? _self.aiServiceOnError : aiServiceOnError // ignore: cast_nullable_to_non_nullable
as bool,chatSessionId: freezed == chatSessionId ? _self.chatSessionId : chatSessionId // ignore: cast_nullable_to_non_nullable
as String?,videoPlayerController: freezed == videoPlayerController ? _self.videoPlayerController : videoPlayerController // ignore: cast_nullable_to_non_nullable
as VideoPlayerController?,
  ));
}


}

// dart format on
