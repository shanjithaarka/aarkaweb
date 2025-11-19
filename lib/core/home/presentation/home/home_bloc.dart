import 'dart:html' as html;

import 'package:aarkaweb/core/home/presentation/home/html5_playlist_manager.dart';
import 'package:aarkaweb/services/api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:video_player/video_player.dart';

part 'home_bloc.freezed.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  Html5PlaylistManager? _playlistManager;
  final ApiService apiService;

  HomeBloc(this.apiService) : super(const HomeState()) {
    Future<VideoPlayerController> initializeVidePlayer() async {
      final _controller = VideoPlayerController.networkUrl(
        Uri.parse(
          'https://firebasestorage.googleapis.com/v0/b/agentiqminds-2b050.firebasestorage.app/o/output.mp4?alt=media&token=34ce3e72-0a10-4458-8efb-6743f5fa8e59',
        ),
        videoPlayerOptions: VideoPlayerOptions(
          allowBackgroundPlayback: true,
          webOptions: VideoPlayerWebOptions(allowContextMenu: false),
        ),
      );
      await _controller.initialize();
      await _controller.setLooping(true);
      await _controller.setVolume(0.0);
      await _controller.setPlaybackSpeed(1.25);
      await _controller.play();
      return _controller;
    }

    on<InitEvent>((event, emit) async {
      /*
      /// BACKUP: when using Html5PlaylistManager
      _playlistManager = Html5PlaylistManager();
      await _playlistManager?.initialize();

      // Set the video element directly - it's a single looping video
      final video = _playlistManager?.currentVideo;
      if (video != null) {
        emit(state.copyWith(videoElement: video, isVideoInitialized: true));
      }
      */
      final videoController = await initializeVidePlayer();
      emit(
        state.copyWith(
          videoPlayerController: videoController,
          isVideoInitialized: true,
        ),
      );
    });

    on<ResumeVideoEvent>((event, emit) async {
      /*
      final video = state.videoElement;

      if (video != null) {
        try {
          // Only play if video is paused to avoid unnecessary calls
          if (video.paused) {
            await video.play();
            debugPrint('Video resumed successfully');
          } else {
            debugPrint('Video is already playing');
          }
        } catch (e) {
          debugPrint('Error resuming video: $e');
        }
      } else {
        debugPrint('Cannot resume: video element is null');
      }
      */

      final controller = state.videoPlayerController;
      if (controller != null) {
        try {
          if (!controller.value.isPlaying) {
            await controller.play();
            debugPrint('VideoPlayerController resumed successfully');
          } else {
            debugPrint('VideoPlayerController is already playing');
          }
        } catch (e) {
          debugPrint('Error resuming VideoPlayerController: $e');
        }
        emit(state.copyWith(videoPlayerController: controller));
      } else {
        debugPrint('Cannot resume: VideoPlayerController is null');
      }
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
    // _playlistManager?.dispose();
    state.videoPlayerController?.dispose();
    return super.close();
  }
}

@freezed
abstract class HomeEvent with _$HomeEvent {
  const factory HomeEvent.init() = InitEvent;
  const factory HomeEvent.resumeVideo() = ResumeVideoEvent;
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
    @Default(false) bool isChatTyping,
    @Default([
      {MessageSender.aarkaAI: "Hello! How can I assist you today?"},
    ])
    List<Map<MessageSender, String>> chatMessages,
    @Default(false) bool aiServiceOnError,
    @Default(null) String? chatSessionId,
    @Default(null) VideoPlayerController? videoPlayerController,
  }) = _HomeState;
}
