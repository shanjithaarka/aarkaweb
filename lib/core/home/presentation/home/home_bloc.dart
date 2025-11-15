import 'dart:html' as html;

import 'package:aarkaweb/core/home/presentation/home/html5_playlist_manager.dart';
import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/services/api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'home_bloc.freezed.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  Html5PlaylistManager? _playlistManager;
  final ApiService apiService;

  HomeBloc(this.apiService) : super(const HomeState()) {
    on<InitEvent>((event, emit) async {
      _playlistManager = Html5PlaylistManager();
      await _playlistManager?.initialize();

      // Listen to video changes and update state
      _playlistManager?.videoStream.listen((video) {
        add(HomeEvent.nextVideo(video, video.src));
      });
    });

    on<ResumeVideoEvent>((event, emit) async {
      final video = state.videoElement;

      if (video != null) {
        try {
          // Only play if video is paused to avoid unnecessary calls
          if (video.paused) {
            await video.play();
            print('Video resumed successfully');
          } else {
            print('Video is already playing');
          }
        } catch (e) {
          print('Error resuming video: $e');
        }
      } else {
        print('Cannot resume: video element is null');
      }
    });

    on<NextVideoEvent>((event, emit) {
      emit(
        state.copyWith(
          videoElement: event.videoElement,
          currentVideoAsset: event.currentVideoAsset,
          isVideoInitialized: true,
        ),
      );
    });

    on<AddUserMessageEvent>((event, emit) async {
      final updatedMessages = List<Map<MessageSender, String>>.from(
        state.chatMessages,
      )..add({MessageSender.user: event.message});

      final newChatSessionId =
          state.chatSessionId ?? DateTime.now().toIso8601String();

      emit(
        state.copyWith(
          chatMessages: updatedMessages,
          isChatTyping: true,
          chatSessionId: newChatSessionId,
        ),
      );

      final response = await apiService.postUserMessage(
        event.message,
        newChatSessionId,
      );

      if (!response.value1) {
        emit(state.copyWith(isChatTyping: false, aiServiceOnError: true));
        return;
      }

      final aiMessages = List<Map<MessageSender, String>>.from(updatedMessages)
        ..add({
          MessageSender.aarkaAI: response.value2 ?? "There was no response.",
        });

      emit(state.copyWith(chatMessages: aiMessages, isChatTyping: false));
    });

    on<AddAIMessageEvent>((event, emit) {
      final updatedMessages = List<Map<MessageSender, String>>.from(
        state.chatMessages,
      )..add({MessageSender.aarkaAI: event.message});

      emit(state.copyWith(chatMessages: updatedMessages, isChatTyping: false));
    });

    on<SetChatTypingEvent>((event, emit) {
      emit(state.copyWith(isChatTyping: event.isTyping));
    });
    on<SetAIServiceOnErrorEvent>((event, emit) {
      emit(state.copyWith(aiServiceOnError: event.isError));
    });
  }

  @override
  Future<void> close() {
    _playlistManager?.dispose();
    return super.close();
  }
}

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.init() = InitEvent;
  const factory HomeEvent.resumeVideo() = ResumeVideoEvent;
  const factory HomeEvent.nextVideo(
    html.VideoElement videoElement,
    String currentVideoAsset,
  ) = NextVideoEvent;
  const factory HomeEvent.addUserMessage(String message) = AddUserMessageEvent;
  const factory HomeEvent.addAIMessage(String message) = AddAIMessageEvent;
  const factory HomeEvent.setChatTyping(bool isTyping) = SetChatTypingEvent;
  const factory HomeEvent.setAIServiceOnError(bool isError) =
      SetAIServiceOnErrorEvent;
}

enum MessageSender { user, aarkaAI }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isDarkMode,
    @Default(false) bool isVideoInitialized,
    @Default(null) html.VideoElement? videoElement,
    @Default(AppAssets.heroPart1) String currentVideoAsset,
    @Default(false) bool isChatTyping,
    @Default([
      {MessageSender.aarkaAI: "Hello! How can I assist you today?"},
    ])
    List<Map<MessageSender, String>> chatMessages,
    @Default(false) bool aiServiceOnError,
    @Default(null) String? chatSessionId,
  }) = _HomeState;
}
