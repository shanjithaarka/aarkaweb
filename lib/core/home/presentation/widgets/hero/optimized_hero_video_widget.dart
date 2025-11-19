import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

import 'package:aarkaweb/core/home/presentation/home/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show ReadContext, BlocBuilder;

class OptimizedHeroVideoWidget extends StatefulWidget {
  const OptimizedHeroVideoWidget({super.key});

  @override
  State<OptimizedHeroVideoWidget> createState() =>
      _OptimizedHeroVideoWidgetState();
}

class _OptimizedHeroVideoWidgetState extends State<OptimizedHeroVideoWidget>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true; // Keep widget alive to avoid rebuilds

  String? _currentViewType;

  @override
  void initState() {
    super.initState();
    debugPrint('OptimizedHeroVideoWidget initialized');
    // Resume video when widget is recreated after navigation
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted)
        return; // Safety check to prevent accessing unmounted context

      try {
        final bloc = context.read<HomeBloc>();
        final video = bloc.state.videoElement;

        if (video != null) {
          debugPrint(
            'Video state - paused: ${video.paused}, currentTime: ${video.currentTime}, readyState: ${video.readyState}',
          );

          // Ensure video is properly configured
          video.muted = true;
          video.setAttribute('playsinline', 'true');
          video.setAttribute('webkit-playsinline', 'true');

          // Wait a bit for platform view to be fully attached
          await Future.delayed(const Duration(milliseconds: 100));

          if (!mounted) return;

          // Only attempt to play if video exists and is paused
          if (video.paused) {
            await video.play();
            debugPrint('Video resumed successfully - paused: ${video.paused}');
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
  void dispose() {
    // Don't pause video or access BLoC during dispose to:
    // 1. Prevent _unmount errors from accessing context during widget teardown
    // 2. Allow video to continue playing (BLoC persists across navigation)
    // The playlist manager handles video lifecycle independently

    super.dispose();
  }

  void _registerVideoElement(html.VideoElement videoElement) {
    final viewType = 'hero-video-${videoElement.hashCode}';

    if (_currentViewType != viewType) {
      // Ensure video element is properly configured
      videoElement.controls = false;
      videoElement.style.pointerEvents = 'none';
      videoElement.style.width = '100%';
      videoElement.style.height = '100%';
      videoElement.style.objectFit = 'cover';

      // Only register if not already registered
      try {
        ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
          return videoElement;
        });
        _currentViewType = viewType;
      } catch (e) {
        // View might already be registered, just use it

        _currentViewType = viewType;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin

    return BlocBuilder<HomeBloc, HomeState>(
      bloc: context.read<HomeBloc>(),
      buildWhen:
          (previous, current) =>
              previous.videoElement != current.videoElement ||
              previous.isVideoInitialized != current.isVideoInitialized,
      builder: (context, state) {
        if (!state.isVideoInitialized || state.videoElement == null) {
          return SizedBox.shrink();
        }

        _registerVideoElement(state.videoElement!);

        // Ensure video plays after the view is rendered
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted &&
              state.videoElement != null &&
              state.videoElement!.paused) {
            state.videoElement!.play().catchError((e) {
              debugPrint('Error playing video in build: $e');
            });
          }
        });

        return RepaintBoundary(
          child: HtmlElementView(viewType: _currentViewType!),
        );
      },
    );
  }
}
