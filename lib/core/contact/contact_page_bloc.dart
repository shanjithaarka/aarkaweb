import 'package:aarkaweb/services/api_service.dart';
import 'package:aarkaweb/utils/validations.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'contact_page_bloc.freezed.dart';

@injectable
class ContactPageBloc extends Bloc<ContactPageEvent, ContactPageState> {
  final ApiService _apiService;
  ContactPageBloc(this._apiService) : super(const ContactPageState()) {
    on<SetSelectedServicesEvent>((event, emit) {
      emit(state.copyWith(selectedServices: event.services));
    });

    on<SubmitUserFormEvent>((event, emit) async {
      emit(state.copyWith(isUserFormSubmitting: true));
      final isValid = validateUserForm(event._params);
      if (isValid != null) {
        // Handle validation error (e.g., emit an error state or log)
        emit(
          state.copyWith(
            isUserFormSubmitting: false,
            showErrorDialog: true,
            errorMessage: isValid,
          ),
        );
        return;
      }

      final result = await _apiService.submitContactForm(event.params);

      if (!result.value1) {
        emit(
          state.copyWith(
            isUserFormSubmitting: false,
            showErrorDialog: true,
            errorMessage: result.value2 ?? "An unexpected error occurred.",
          ),
        );
      } else {
        emit(
          state.copyWith(
            isUserFormSubmitting: false,
            showSuccessDialog: true,
            successMessage:
                "We have received your message successfully. Our team will get back to you shortly.",
          ),
        );
      }
    });

    on<SubmitVendorFormEvent>((event, emit) async {
      emit(state.copyWith(isVendorFormSubmitting: true));

      final isValid = validateVendorForm(event.params, state.selectedServices);
      if (isValid != null) {
        // Handle validation error (e.g., emit an error state or log)
        emit(
          state.copyWith(
            isVendorFormSubmitting: false,
            showErrorDialog: true,
            errorMessage: isValid,
          ),
        );
        return;
      }

      final result = await _apiService.submitContactForm(event.params);

      if (!result.value1) {
        emit(
          state.copyWith(
            isVendorFormSubmitting: false,
            showErrorDialog: true,
            errorMessage: result.value2 ?? "An unexpected error occurred.",
          ),
        );
      } else {
        emit(
          state.copyWith(
            isVendorFormSubmitting: false,
            showSuccessDialog: true,
            successMessage:
                "We have received your message successfully. Our team will get back to you shortly.",
          ),
        );
      }
    });

    on<ResetUserFormEvent>((event, emit) {
      emit(state.copyWith(selectedTabIndex: 0));
    });

    on<ResetVendorFormEvent>((event, emit) {
      emit(state.copyWith(selectedTabIndex: 1));
    });

    on<ResetAlertsEvent>((event, emit) {
      emit(
        state.copyWith(
          showErrorDialog: false,
          errorMessage: '',
          showSuccessDialog: false,
          successMessage: '',
        ),
      );
    });
  }

  @override
  Future<void> close() {
    // Dispose resources if needed
    return super.close();
  }
}

@freezed
abstract class ContactPageEvent with _$ContactPageEvent {
  const factory ContactPageEvent.setSelectedServices(String services) =
      SetSelectedServicesEvent;
  const factory ContactPageEvent.submitUserForm(Map<String, String> params) =
      SubmitUserFormEvent;
  const factory ContactPageEvent.submitVendorForm(Map<String, String> params) =
      SubmitVendorFormEvent;
  const factory ContactPageEvent.resetUserForm() = ResetUserFormEvent;
  const factory ContactPageEvent.resetVendorForm() = ResetVendorFormEvent;
  const factory ContactPageEvent.resetAlerts() = ResetAlertsEvent;
}

@freezed
abstract class ContactPageState with _$ContactPageState {
  const factory ContactPageState({
    @Default('') String selectedServices,
    @Default(false) bool isVendorFormSubmitting,
    @Default(false) bool isUserFormSubmitting,
    @Default(0) int selectedTabIndex,
    @Default(false) bool showErrorDialog,
    @Default('') String errorMessage,
    @Default(false) bool showSuccessDialog,
    @Default('') String successMessage,
  }) = _ContactPageState;
}
