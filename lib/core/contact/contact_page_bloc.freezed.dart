// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_page_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactPageEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactPageEvent()';
}


}

/// @nodoc
class $ContactPageEventCopyWith<$Res>  {
$ContactPageEventCopyWith(ContactPageEvent _, $Res Function(ContactPageEvent) __);
}


/// Adds pattern-matching-related methods to [ContactPageEvent].
extension ContactPageEventPatterns on ContactPageEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SetSelectedServicesEvent value)?  setSelectedServices,TResult Function( SubmitUserFormEvent value)?  submitUserForm,TResult Function( SubmitVendorFormEvent value)?  submitVendorForm,TResult Function( ResetUserFormEvent value)?  resetUserForm,TResult Function( ResetVendorFormEvent value)?  resetVendorForm,TResult Function( ResetAlertsEvent value)?  resetAlerts,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SetSelectedServicesEvent() when setSelectedServices != null:
return setSelectedServices(_that);case SubmitUserFormEvent() when submitUserForm != null:
return submitUserForm(_that);case SubmitVendorFormEvent() when submitVendorForm != null:
return submitVendorForm(_that);case ResetUserFormEvent() when resetUserForm != null:
return resetUserForm(_that);case ResetVendorFormEvent() when resetVendorForm != null:
return resetVendorForm(_that);case ResetAlertsEvent() when resetAlerts != null:
return resetAlerts(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SetSelectedServicesEvent value)  setSelectedServices,required TResult Function( SubmitUserFormEvent value)  submitUserForm,required TResult Function( SubmitVendorFormEvent value)  submitVendorForm,required TResult Function( ResetUserFormEvent value)  resetUserForm,required TResult Function( ResetVendorFormEvent value)  resetVendorForm,required TResult Function( ResetAlertsEvent value)  resetAlerts,}){
final _that = this;
switch (_that) {
case SetSelectedServicesEvent():
return setSelectedServices(_that);case SubmitUserFormEvent():
return submitUserForm(_that);case SubmitVendorFormEvent():
return submitVendorForm(_that);case ResetUserFormEvent():
return resetUserForm(_that);case ResetVendorFormEvent():
return resetVendorForm(_that);case ResetAlertsEvent():
return resetAlerts(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SetSelectedServicesEvent value)?  setSelectedServices,TResult? Function( SubmitUserFormEvent value)?  submitUserForm,TResult? Function( SubmitVendorFormEvent value)?  submitVendorForm,TResult? Function( ResetUserFormEvent value)?  resetUserForm,TResult? Function( ResetVendorFormEvent value)?  resetVendorForm,TResult? Function( ResetAlertsEvent value)?  resetAlerts,}){
final _that = this;
switch (_that) {
case SetSelectedServicesEvent() when setSelectedServices != null:
return setSelectedServices(_that);case SubmitUserFormEvent() when submitUserForm != null:
return submitUserForm(_that);case SubmitVendorFormEvent() when submitVendorForm != null:
return submitVendorForm(_that);case ResetUserFormEvent() when resetUserForm != null:
return resetUserForm(_that);case ResetVendorFormEvent() when resetVendorForm != null:
return resetVendorForm(_that);case ResetAlertsEvent() when resetAlerts != null:
return resetAlerts(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String services)?  setSelectedServices,TResult Function( Map<String, String> params)?  submitUserForm,TResult Function( Map<String, String> params)?  submitVendorForm,TResult Function()?  resetUserForm,TResult Function()?  resetVendorForm,TResult Function()?  resetAlerts,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SetSelectedServicesEvent() when setSelectedServices != null:
return setSelectedServices(_that.services);case SubmitUserFormEvent() when submitUserForm != null:
return submitUserForm(_that.params);case SubmitVendorFormEvent() when submitVendorForm != null:
return submitVendorForm(_that.params);case ResetUserFormEvent() when resetUserForm != null:
return resetUserForm();case ResetVendorFormEvent() when resetVendorForm != null:
return resetVendorForm();case ResetAlertsEvent() when resetAlerts != null:
return resetAlerts();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String services)  setSelectedServices,required TResult Function( Map<String, String> params)  submitUserForm,required TResult Function( Map<String, String> params)  submitVendorForm,required TResult Function()  resetUserForm,required TResult Function()  resetVendorForm,required TResult Function()  resetAlerts,}) {final _that = this;
switch (_that) {
case SetSelectedServicesEvent():
return setSelectedServices(_that.services);case SubmitUserFormEvent():
return submitUserForm(_that.params);case SubmitVendorFormEvent():
return submitVendorForm(_that.params);case ResetUserFormEvent():
return resetUserForm();case ResetVendorFormEvent():
return resetVendorForm();case ResetAlertsEvent():
return resetAlerts();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String services)?  setSelectedServices,TResult? Function( Map<String, String> params)?  submitUserForm,TResult? Function( Map<String, String> params)?  submitVendorForm,TResult? Function()?  resetUserForm,TResult? Function()?  resetVendorForm,TResult? Function()?  resetAlerts,}) {final _that = this;
switch (_that) {
case SetSelectedServicesEvent() when setSelectedServices != null:
return setSelectedServices(_that.services);case SubmitUserFormEvent() when submitUserForm != null:
return submitUserForm(_that.params);case SubmitVendorFormEvent() when submitVendorForm != null:
return submitVendorForm(_that.params);case ResetUserFormEvent() when resetUserForm != null:
return resetUserForm();case ResetVendorFormEvent() when resetVendorForm != null:
return resetVendorForm();case ResetAlertsEvent() when resetAlerts != null:
return resetAlerts();case _:
  return null;

}
}

}

/// @nodoc


class SetSelectedServicesEvent implements ContactPageEvent {
  const SetSelectedServicesEvent(this.services);
  

 final  String services;

/// Create a copy of ContactPageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetSelectedServicesEventCopyWith<SetSelectedServicesEvent> get copyWith => _$SetSelectedServicesEventCopyWithImpl<SetSelectedServicesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetSelectedServicesEvent&&(identical(other.services, services) || other.services == services));
}


@override
int get hashCode => Object.hash(runtimeType,services);

@override
String toString() {
  return 'ContactPageEvent.setSelectedServices(services: $services)';
}


}

/// @nodoc
abstract mixin class $SetSelectedServicesEventCopyWith<$Res> implements $ContactPageEventCopyWith<$Res> {
  factory $SetSelectedServicesEventCopyWith(SetSelectedServicesEvent value, $Res Function(SetSelectedServicesEvent) _then) = _$SetSelectedServicesEventCopyWithImpl;
@useResult
$Res call({
 String services
});




}
/// @nodoc
class _$SetSelectedServicesEventCopyWithImpl<$Res>
    implements $SetSelectedServicesEventCopyWith<$Res> {
  _$SetSelectedServicesEventCopyWithImpl(this._self, this._then);

  final SetSelectedServicesEvent _self;
  final $Res Function(SetSelectedServicesEvent) _then;

/// Create a copy of ContactPageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? services = null,}) {
  return _then(SetSelectedServicesEvent(
null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SubmitUserFormEvent implements ContactPageEvent {
  const SubmitUserFormEvent(final  Map<String, String> params): _params = params;
  

 final  Map<String, String> _params;
 Map<String, String> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of ContactPageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitUserFormEventCopyWith<SubmitUserFormEvent> get copyWith => _$SubmitUserFormEventCopyWithImpl<SubmitUserFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitUserFormEvent&&const DeepCollectionEquality().equals(other._params, _params));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_params));

@override
String toString() {
  return 'ContactPageEvent.submitUserForm(params: $params)';
}


}

/// @nodoc
abstract mixin class $SubmitUserFormEventCopyWith<$Res> implements $ContactPageEventCopyWith<$Res> {
  factory $SubmitUserFormEventCopyWith(SubmitUserFormEvent value, $Res Function(SubmitUserFormEvent) _then) = _$SubmitUserFormEventCopyWithImpl;
@useResult
$Res call({
 Map<String, String> params
});




}
/// @nodoc
class _$SubmitUserFormEventCopyWithImpl<$Res>
    implements $SubmitUserFormEventCopyWith<$Res> {
  _$SubmitUserFormEventCopyWithImpl(this._self, this._then);

  final SubmitUserFormEvent _self;
  final $Res Function(SubmitUserFormEvent) _then;

/// Create a copy of ContactPageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(SubmitUserFormEvent(
null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc


class SubmitVendorFormEvent implements ContactPageEvent {
  const SubmitVendorFormEvent(final  Map<String, String> params): _params = params;
  

 final  Map<String, String> _params;
 Map<String, String> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of ContactPageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitVendorFormEventCopyWith<SubmitVendorFormEvent> get copyWith => _$SubmitVendorFormEventCopyWithImpl<SubmitVendorFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitVendorFormEvent&&const DeepCollectionEquality().equals(other._params, _params));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_params));

@override
String toString() {
  return 'ContactPageEvent.submitVendorForm(params: $params)';
}


}

/// @nodoc
abstract mixin class $SubmitVendorFormEventCopyWith<$Res> implements $ContactPageEventCopyWith<$Res> {
  factory $SubmitVendorFormEventCopyWith(SubmitVendorFormEvent value, $Res Function(SubmitVendorFormEvent) _then) = _$SubmitVendorFormEventCopyWithImpl;
@useResult
$Res call({
 Map<String, String> params
});




}
/// @nodoc
class _$SubmitVendorFormEventCopyWithImpl<$Res>
    implements $SubmitVendorFormEventCopyWith<$Res> {
  _$SubmitVendorFormEventCopyWithImpl(this._self, this._then);

  final SubmitVendorFormEvent _self;
  final $Res Function(SubmitVendorFormEvent) _then;

/// Create a copy of ContactPageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(SubmitVendorFormEvent(
null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc


class ResetUserFormEvent implements ContactPageEvent {
  const ResetUserFormEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetUserFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactPageEvent.resetUserForm()';
}


}




/// @nodoc


class ResetVendorFormEvent implements ContactPageEvent {
  const ResetVendorFormEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetVendorFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactPageEvent.resetVendorForm()';
}


}




/// @nodoc


class ResetAlertsEvent implements ContactPageEvent {
  const ResetAlertsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetAlertsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactPageEvent.resetAlerts()';
}


}




/// @nodoc
mixin _$ContactPageState {

 String get selectedServices; bool get isVendorFormSubmitting; bool get isUserFormSubmitting; int get selectedTabIndex; bool get showErrorDialog; String get errorMessage; bool get showSuccessDialog; String get successMessage;
/// Create a copy of ContactPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactPageStateCopyWith<ContactPageState> get copyWith => _$ContactPageStateCopyWithImpl<ContactPageState>(this as ContactPageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactPageState&&(identical(other.selectedServices, selectedServices) || other.selectedServices == selectedServices)&&(identical(other.isVendorFormSubmitting, isVendorFormSubmitting) || other.isVendorFormSubmitting == isVendorFormSubmitting)&&(identical(other.isUserFormSubmitting, isUserFormSubmitting) || other.isUserFormSubmitting == isUserFormSubmitting)&&(identical(other.selectedTabIndex, selectedTabIndex) || other.selectedTabIndex == selectedTabIndex)&&(identical(other.showErrorDialog, showErrorDialog) || other.showErrorDialog == showErrorDialog)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.showSuccessDialog, showSuccessDialog) || other.showSuccessDialog == showSuccessDialog)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedServices,isVendorFormSubmitting,isUserFormSubmitting,selectedTabIndex,showErrorDialog,errorMessage,showSuccessDialog,successMessage);

@override
String toString() {
  return 'ContactPageState(selectedServices: $selectedServices, isVendorFormSubmitting: $isVendorFormSubmitting, isUserFormSubmitting: $isUserFormSubmitting, selectedTabIndex: $selectedTabIndex, showErrorDialog: $showErrorDialog, errorMessage: $errorMessage, showSuccessDialog: $showSuccessDialog, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $ContactPageStateCopyWith<$Res>  {
  factory $ContactPageStateCopyWith(ContactPageState value, $Res Function(ContactPageState) _then) = _$ContactPageStateCopyWithImpl;
@useResult
$Res call({
 String selectedServices, bool isVendorFormSubmitting, bool isUserFormSubmitting, int selectedTabIndex, bool showErrorDialog, String errorMessage, bool showSuccessDialog, String successMessage
});




}
/// @nodoc
class _$ContactPageStateCopyWithImpl<$Res>
    implements $ContactPageStateCopyWith<$Res> {
  _$ContactPageStateCopyWithImpl(this._self, this._then);

  final ContactPageState _self;
  final $Res Function(ContactPageState) _then;

/// Create a copy of ContactPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedServices = null,Object? isVendorFormSubmitting = null,Object? isUserFormSubmitting = null,Object? selectedTabIndex = null,Object? showErrorDialog = null,Object? errorMessage = null,Object? showSuccessDialog = null,Object? successMessage = null,}) {
  return _then(_self.copyWith(
selectedServices: null == selectedServices ? _self.selectedServices : selectedServices // ignore: cast_nullable_to_non_nullable
as String,isVendorFormSubmitting: null == isVendorFormSubmitting ? _self.isVendorFormSubmitting : isVendorFormSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isUserFormSubmitting: null == isUserFormSubmitting ? _self.isUserFormSubmitting : isUserFormSubmitting // ignore: cast_nullable_to_non_nullable
as bool,selectedTabIndex: null == selectedTabIndex ? _self.selectedTabIndex : selectedTabIndex // ignore: cast_nullable_to_non_nullable
as int,showErrorDialog: null == showErrorDialog ? _self.showErrorDialog : showErrorDialog // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,showSuccessDialog: null == showSuccessDialog ? _self.showSuccessDialog : showSuccessDialog // ignore: cast_nullable_to_non_nullable
as bool,successMessage: null == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactPageState].
extension ContactPageStatePatterns on ContactPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactPageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactPageState value)  $default,){
final _that = this;
switch (_that) {
case _ContactPageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactPageState value)?  $default,){
final _that = this;
switch (_that) {
case _ContactPageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String selectedServices,  bool isVendorFormSubmitting,  bool isUserFormSubmitting,  int selectedTabIndex,  bool showErrorDialog,  String errorMessage,  bool showSuccessDialog,  String successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactPageState() when $default != null:
return $default(_that.selectedServices,_that.isVendorFormSubmitting,_that.isUserFormSubmitting,_that.selectedTabIndex,_that.showErrorDialog,_that.errorMessage,_that.showSuccessDialog,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String selectedServices,  bool isVendorFormSubmitting,  bool isUserFormSubmitting,  int selectedTabIndex,  bool showErrorDialog,  String errorMessage,  bool showSuccessDialog,  String successMessage)  $default,) {final _that = this;
switch (_that) {
case _ContactPageState():
return $default(_that.selectedServices,_that.isVendorFormSubmitting,_that.isUserFormSubmitting,_that.selectedTabIndex,_that.showErrorDialog,_that.errorMessage,_that.showSuccessDialog,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String selectedServices,  bool isVendorFormSubmitting,  bool isUserFormSubmitting,  int selectedTabIndex,  bool showErrorDialog,  String errorMessage,  bool showSuccessDialog,  String successMessage)?  $default,) {final _that = this;
switch (_that) {
case _ContactPageState() when $default != null:
return $default(_that.selectedServices,_that.isVendorFormSubmitting,_that.isUserFormSubmitting,_that.selectedTabIndex,_that.showErrorDialog,_that.errorMessage,_that.showSuccessDialog,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ContactPageState implements ContactPageState {
  const _ContactPageState({this.selectedServices = '', this.isVendorFormSubmitting = false, this.isUserFormSubmitting = false, this.selectedTabIndex = 0, this.showErrorDialog = false, this.errorMessage = '', this.showSuccessDialog = false, this.successMessage = ''});
  

@override@JsonKey() final  String selectedServices;
@override@JsonKey() final  bool isVendorFormSubmitting;
@override@JsonKey() final  bool isUserFormSubmitting;
@override@JsonKey() final  int selectedTabIndex;
@override@JsonKey() final  bool showErrorDialog;
@override@JsonKey() final  String errorMessage;
@override@JsonKey() final  bool showSuccessDialog;
@override@JsonKey() final  String successMessage;

/// Create a copy of ContactPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactPageStateCopyWith<_ContactPageState> get copyWith => __$ContactPageStateCopyWithImpl<_ContactPageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactPageState&&(identical(other.selectedServices, selectedServices) || other.selectedServices == selectedServices)&&(identical(other.isVendorFormSubmitting, isVendorFormSubmitting) || other.isVendorFormSubmitting == isVendorFormSubmitting)&&(identical(other.isUserFormSubmitting, isUserFormSubmitting) || other.isUserFormSubmitting == isUserFormSubmitting)&&(identical(other.selectedTabIndex, selectedTabIndex) || other.selectedTabIndex == selectedTabIndex)&&(identical(other.showErrorDialog, showErrorDialog) || other.showErrorDialog == showErrorDialog)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.showSuccessDialog, showSuccessDialog) || other.showSuccessDialog == showSuccessDialog)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedServices,isVendorFormSubmitting,isUserFormSubmitting,selectedTabIndex,showErrorDialog,errorMessage,showSuccessDialog,successMessage);

@override
String toString() {
  return 'ContactPageState(selectedServices: $selectedServices, isVendorFormSubmitting: $isVendorFormSubmitting, isUserFormSubmitting: $isUserFormSubmitting, selectedTabIndex: $selectedTabIndex, showErrorDialog: $showErrorDialog, errorMessage: $errorMessage, showSuccessDialog: $showSuccessDialog, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$ContactPageStateCopyWith<$Res> implements $ContactPageStateCopyWith<$Res> {
  factory _$ContactPageStateCopyWith(_ContactPageState value, $Res Function(_ContactPageState) _then) = __$ContactPageStateCopyWithImpl;
@override @useResult
$Res call({
 String selectedServices, bool isVendorFormSubmitting, bool isUserFormSubmitting, int selectedTabIndex, bool showErrorDialog, String errorMessage, bool showSuccessDialog, String successMessage
});




}
/// @nodoc
class __$ContactPageStateCopyWithImpl<$Res>
    implements _$ContactPageStateCopyWith<$Res> {
  __$ContactPageStateCopyWithImpl(this._self, this._then);

  final _ContactPageState _self;
  final $Res Function(_ContactPageState) _then;

/// Create a copy of ContactPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedServices = null,Object? isVendorFormSubmitting = null,Object? isUserFormSubmitting = null,Object? selectedTabIndex = null,Object? showErrorDialog = null,Object? errorMessage = null,Object? showSuccessDialog = null,Object? successMessage = null,}) {
  return _then(_ContactPageState(
selectedServices: null == selectedServices ? _self.selectedServices : selectedServices // ignore: cast_nullable_to_non_nullable
as String,isVendorFormSubmitting: null == isVendorFormSubmitting ? _self.isVendorFormSubmitting : isVendorFormSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isUserFormSubmitting: null == isUserFormSubmitting ? _self.isUserFormSubmitting : isUserFormSubmitting // ignore: cast_nullable_to_non_nullable
as bool,selectedTabIndex: null == selectedTabIndex ? _self.selectedTabIndex : selectedTabIndex // ignore: cast_nullable_to_non_nullable
as int,showErrorDialog: null == showErrorDialog ? _self.showErrorDialog : showErrorDialog // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,showSuccessDialog: null == showSuccessDialog ? _self.showSuccessDialog : showSuccessDialog // ignore: cast_nullable_to_non_nullable
as bool,successMessage: null == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
