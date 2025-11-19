import 'package:aarkaweb/core/home/presentation/home/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';

class NewVideoPlayerWidget extends StatefulWidget {
  const NewVideoPlayerWidget({super.key});

  @override
  State<NewVideoPlayerWidget> createState() => _NewVideoPlayerWidgetState();
}

class _NewVideoPlayerWidgetState extends State<NewVideoPlayerWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted)
        return; // Safety check to prevent accessing unmounted context

      try {
        final bloc = context.read<HomeBloc>();
        final video = bloc.state.videoPlayerController;

        if (video != null) {
          debugPrint(
            'Video state - paused: ${video.value.isPlaying}, currentTime: ${video.value.position}, readyState: ${video.value.isInitialized}',
          );

          // Ensure video is properly configured
          video.setVolume(0.0);
          video.setPlaybackSpeed(1.25);
          video.setLooping(true);
          video.play();

          // Wait a bit for platform view to be fully attached
          await Future.delayed(const Duration(milliseconds: 100));

          if (!mounted) return;

          // Only attempt to play if video exists and is paused
          if (video.value.isInitialized && !video.value.isPlaying) {
            await video.play();
            debugPrint(
              'Video resumed successfully - paused: ${video.value.isPlaying}',
            );
          } else {
            debugPrint('Video is already playing');
          }
        } else {
          debugPrint('Video element is null');
        }
      } catch (e) {
        debugPrint('Error resuming video: $e');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return state.videoPlayerController == null
            ? const SizedBox.shrink()
            : RepaintBoundary(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        height: state.videoPlayerController!.value.size.height,
                        width: state.videoPlayerController!.value.size.width,
                        child: Center(
                          child: VideoPlayer(state.videoPlayerController!),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
      },
    );
  }
}
