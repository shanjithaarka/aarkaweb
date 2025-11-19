// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AppEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AppEvent()';
}


}

/// @nodoc
class $AppEventCopyWith<$Res>  {
$AppEventCopyWith(AppEvent _, $Res Function(AppEvent) __);
}


/// Adds pattern-matching-related methods to [AppEvent].
extension AppEventPatterns on AppEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ToggleDarkModeEvent value)?  toggleDarkMode,TResult Function( SubmitAdPopupRequestEvent value)?  submitAdPopupRequest,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ToggleDarkModeEvent() when toggleDarkMode != null:
return toggleDarkMode(_that);case SubmitAdPopupRequestEvent() when submitAdPopupRequest != null:
return submitAdPopupRequest(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ToggleDarkModeEvent value)  toggleDarkMode,required TResult Function( SubmitAdPopupRequestEvent value)  submitAdPopupRequest,}){
final _that = this;
switch (_that) {
case ToggleDarkModeEvent():
return toggleDarkMode(_that);case SubmitAdPopupRequestEvent():
return submitAdPopupRequest(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ToggleDarkModeEvent value)?  toggleDarkMode,TResult? Function( SubmitAdPopupRequestEvent value)?  submitAdPopupRequest,}){
final _that = this;
switch (_that) {
case ToggleDarkModeEvent() when toggleDarkMode != null:
return toggleDarkMode(_that);case SubmitAdPopupRequestEvent() when submitAdPopupRequest != null:
return submitAdPopupRequest(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  toggleDarkMode,TResult Function( Map<String, String> params)?  submitAdPopupRequest,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ToggleDarkModeEvent() when toggleDarkMode != null:
return toggleDarkMode();case SubmitAdPopupRequestEvent() when submitAdPopupRequest != null:
return submitAdPopupRequest(_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  toggleDarkMode,required TResult Function( Map<String, String> params)  submitAdPopupRequest,}) {final _that = this;
switch (_that) {
case ToggleDarkModeEvent():
return toggleDarkMode();case SubmitAdPopupRequestEvent():
return submitAdPopupRequest(_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  toggleDarkMode,TResult? Function( Map<String, String> params)?  submitAdPopupRequest,}) {final _that = this;
switch (_that) {
case ToggleDarkModeEvent() when toggleDarkMode != null:
return toggleDarkMode();case SubmitAdPopupRequestEvent() when submitAdPopupRequest != null:
return submitAdPopupRequest(_that.params);case _:
  return null;

}
}

}

/// @nodoc


class ToggleDarkModeEvent with DiagnosticableTreeMixin implements AppEvent {
  const ToggleDarkModeEvent();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AppEvent.toggleDarkMode'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleDarkModeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AppEvent.toggleDarkMode()';
}


}




/// @nodoc


class SubmitAdPopupRequestEvent with DiagnosticableTreeMixin implements AppEvent {
  const SubmitAdPopupRequestEvent(final  Map<String, String> params): _params = params;
  

 final  Map<String, String> _params;
 Map<String, String> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitAdPopupRequestEventCopyWith<SubmitAdPopupRequestEvent> get copyWith => _$SubmitAdPopupRequestEventCopyWithImpl<SubmitAdPopupRequestEvent>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AppEvent.submitAdPopupRequest'))
    ..add(DiagnosticsProperty('params', params));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitAdPopupRequestEvent&&const DeepCollectionEquality().equals(other._params, _params));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_params));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AppEvent.submitAdPopupRequest(params: $params)';
}


}

/// @nodoc
abstract mixin class $SubmitAdPopupRequestEventCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory $SubmitAdPopupRequestEventCopyWith(SubmitAdPopupRequestEvent value, $Res Function(SubmitAdPopupRequestEvent) _then) = _$SubmitAdPopupRequestEventCopyWithImpl;
@useResult
$Res call({
 Map<String, String> params
});




}
/// @nodoc
class _$SubmitAdPopupRequestEventCopyWithImpl<$Res>
    implements $SubmitAdPopupRequestEventCopyWith<$Res> {
  _$SubmitAdPopupRequestEventCopyWithImpl(this._self, this._then);

  final SubmitAdPopupRequestEvent _self;
  final $Res Function(SubmitAdPopupRequestEvent) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(SubmitAdPopupRequestEvent(
null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$AppState implements DiagnosticableTreeMixin {

 bool get isDarkMode; bool get isAdvPopupRequestInProgress;
/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppStateCopyWith<AppState> get copyWith => _$AppStateCopyWithImpl<AppState>(this as AppState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AppState'))
    ..add(DiagnosticsProperty('isDarkMode', isDarkMode))..add(DiagnosticsProperty('isAdvPopupRequestInProgress', isAdvPopupRequestInProgress));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppState&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.isAdvPopupRequestInProgress, isAdvPopupRequestInProgress) || other.isAdvPopupRequestInProgress == isAdvPopupRequestInProgress));
}


@override
int get hashCode => Object.hash(runtimeType,isDarkMode,isAdvPopupRequestInProgress);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AppState(isDarkMode: $isDarkMode, isAdvPopupRequestInProgress: $isAdvPopupRequestInProgress)';
}


}

/// @nodoc
abstract mixin class $AppStateCopyWith<$Res>  {
  factory $AppStateCopyWith(AppState value, $Res Function(AppState) _then) = _$AppStateCopyWithImpl;
@useResult
$Res call({
 bool isDarkMode, bool isAdvPopupRequestInProgress
});




}
/// @nodoc
class _$AppStateCopyWithImpl<$Res>
    implements $AppStateCopyWith<$Res> {
  _$AppStateCopyWithImpl(this._self, this._then);

  final AppState _self;
  final $Res Function(AppState) _then;

/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isDarkMode = null,Object? isAdvPopupRequestInProgress = null,}) {
  return _then(_self.copyWith(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,isAdvPopupRequestInProgress: null == isAdvPopupRequestInProgress ? _self.isAdvPopupRequestInProgress : isAdvPopupRequestInProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppState].
extension AppStatePatterns on AppState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppState value)  $default,){
final _that = this;
switch (_that) {
case _AppState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppState value)?  $default,){
final _that = this;
switch (_that) {
case _AppState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isDarkMode,  bool isAdvPopupRequestInProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppState() when $default != null:
return $default(_that.isDarkMode,_that.isAdvPopupRequestInProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isDarkMode,  bool isAdvPopupRequestInProgress)  $default,) {final _that = this;
switch (_that) {
case _AppState():
return $default(_that.isDarkMode,_that.isAdvPopupRequestInProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isDarkMode,  bool isAdvPopupRequestInProgress)?  $default,) {final _that = this;
switch (_that) {
case _AppState() when $default != null:
return $default(_that.isDarkMode,_that.isAdvPopupRequestInProgress);case _:
  return null;

}
}

}

/// @nodoc


class _AppState with DiagnosticableTreeMixin implements AppState {
  const _AppState({this.isDarkMode = false, this.isAdvPopupRequestInProgress = false});
  

@override@JsonKey() final  bool isDarkMode;
@override@JsonKey() final  bool isAdvPopupRequestInProgress;

/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppStateCopyWith<_AppState> get copyWith => __$AppStateCopyWithImpl<_AppState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AppState'))
    ..add(DiagnosticsProperty('isDarkMode', isDarkMode))..add(DiagnosticsProperty('isAdvPopupRequestInProgress', isAdvPopupRequestInProgress));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppState&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.isAdvPopupRequestInProgress, isAdvPopupRequestInProgress) || other.isAdvPopupRequestInProgress == isAdvPopupRequestInProgress));
}


@override
int get hashCode => Object.hash(runtimeType,isDarkMode,isAdvPopupRequestInProgress);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AppState(isDarkMode: $isDarkMode, isAdvPopupRequestInProgress: $isAdvPopupRequestInProgress)';
}


}

/// @nodoc
abstract mixin class _$AppStateCopyWith<$Res> implements $AppStateCopyWith<$Res> {
  factory _$AppStateCopyWith(_AppState value, $Res Function(_AppState) _then) = __$AppStateCopyWithImpl;
@override @useResult
$Res call({
 bool isDarkMode, bool isAdvPopupRequestInProgress
});




}
/// @nodoc
class __$AppStateCopyWithImpl<$Res>
    implements _$AppStateCopyWith<$Res> {
  __$AppStateCopyWithImpl(this._self, this._then);

  final _AppState _self;
  final $Res Function(_AppState) _then;

/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isDarkMode = null,Object? isAdvPopupRequestInProgress = null,}) {
  return _then(_AppState(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,isAdvPopupRequestInProgress: null == isAdvPopupRequestInProgress ? _self.isAdvPopupRequestInProgress : isAdvPopupRequestInProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
