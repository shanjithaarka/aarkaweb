import 'package:aarkaweb/core/commons/ad_manager.dart';
import 'package:aarkaweb/services/api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'app_bloc.freezed.dart';

@injectable
class AppBloc extends Bloc<AppEvent, AppState> {
  final ApiService apiService;
  final AdManager adManager;
  AppBloc(this.apiService, this.adManager) : super(const AppState()) {
    on<ToggleDarkModeEvent>((event, emit) {
      emit(state.copyWith(isDarkMode: !state.isDarkMode));
    });

    on<SubmitAdPopupRequestEvent>((event, emit) async {
      if (state.isAdvPopupRequestInProgress) return;

      emit(state.copyWith(isAdvPopupRequestInProgress: true));
      try {
        await apiService.submitAnyForm(event.params);
      } catch (e) {
        if (kDebugMode) {
          print('Error submitting ad popup request: $e');
        }
      } finally {
        emit(state.copyWith(isAdvPopupRequestInProgress: false));
      }
    });
  }
}

@freezed
abstract class AppEvent with _$AppEvent {
  const factory AppEvent.toggleDarkMode() = ToggleDarkModeEvent;
  const factory AppEvent.submitAdPopupRequest(Map<String, String> params) =
      SubmitAdPopupRequestEvent;
}

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    @Default(false) bool isDarkMode,
    @Default(false) bool isAdvPopupRequestInProgress,
  }) = _AppState;
}
