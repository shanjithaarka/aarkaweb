import 'dart:async';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';

class Html5VideoPlayer extends StatefulWidget {
  final List<String> videoAssets;
  final double playbackSpeed;
  final double slowPlaybackSpeed;
  final bool autoPlay;
  final bool muted;

  const Html5VideoPlayer({
    Key? key,
    required this.videoAssets,
    this.playbackSpeed = 1.25,
    this.slowPlaybackSpeed = 1.0,
    this.autoPlay = true,
    this.muted = true,
  }) : super(key: key);

  @override
  State<Html5VideoPlayer> createState() => _Html5VideoPlayerState();
}

class _Html5VideoPlayerState extends State<Html5VideoPlayer> {
  late html.VideoElement _currentVideo;
  html.VideoElement? _nextVideo;
  int _currentIndex = 0;
  final String _viewType =
      'html5-video-${DateTime.now().millisecondsSinceEpoch}';
  bool _isNextVideoReady = false;

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  void _initializeVideoPlayer() {
    // Create the primary video element
    _currentVideo =
        html.VideoElement()
          ..src = widget.videoAssets[_currentIndex]
          ..autoplay = widget.autoPlay
          ..muted = widget.muted
          ..loop = false
          ..style.width = '100%'
          ..style.height = '100%'
          ..style.objectFit = 'cover'
          ..playbackRate = widget.slowPlaybackSpeed
          ..setAttribute('playsinline', 'true')
          ..setAttribute('webkit-playsinline', 'true');

    // Listen for video end
    _currentVideo.onEnded.listen((_) => _onVideoEnded());

    // Listen for play event to update speed
    _currentVideo.onPlaying.listen((_) => _updatePlaybackSpeed());

    // Register the view
    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) => _currentVideo,
    );

    // Preload the next video
    _preloadNextVideo();
  }

  void _preloadNextVideo() {
    final nextIndex = _currentIndex + 1;
    if (nextIndex < widget.videoAssets.length) {
      _nextVideo =
          html.VideoElement()
            ..src = widget.videoAssets[nextIndex]
            ..muted = widget.muted
            ..preload = 'auto'
            ..loop = false;

      // Listen for when the next video is ready
      _nextVideo!.onCanPlayThrough.listen((_) {
        setState(() {
          _isNextVideoReady = true;
        });
        _updatePlaybackSpeed();
      });

      // Start loading
      _nextVideo!.load();
    }
  }

  void _updatePlaybackSpeed() {
    if (_isNextVideoReady) {
      _currentVideo.playbackRate = widget.playbackSpeed;
    } else {
      _currentVideo.playbackRate = widget.slowPlaybackSpeed;
    }
  }

  void _onVideoEnded() {
    final nextIndex = _currentIndex + 1;

    if (_isNextVideoReady && nextIndex < widget.videoAssets.length) {
      // Transition to next video
      _transitionToNextVideo();
    } else {
      // Loop current video until next is ready
      _currentVideo.currentTime = 0;
      _currentVideo.play();
    }
  }

  void _transitionToNextVideo() {
    if (_nextVideo == null) return;

    final nextIndex = _currentIndex + 1;
    if (nextIndex >= widget.videoAssets.length) {
      // Loop back to first video
      _currentIndex = 0;
      _currentVideo.src = widget.videoAssets[_currentIndex];
      _currentVideo.load();
      _currentVideo.play();
      _isNextVideoReady = false;
      _preloadNextVideo();
      return;
    }

    // Swap videos
    final oldVideo = _currentVideo;
    _currentVideo = _nextVideo!;
    _currentIndex = nextIndex;
    _isNextVideoReady = false;

    // Setup new current video
    _currentVideo
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.objectFit = 'cover'
      ..playbackRate = widget.slowPlaybackSpeed
      ..setAttribute('playsinline', 'true')
      ..setAttribute('webkit-playsinline', 'true')
      ..onEnded.listen((_) => _onVideoEnded())
      ..onPlaying.listen((_) => _updatePlaybackSpeed());

    // Play the new video
    _currentVideo.play();

    // Update the view
    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) => _currentVideo,
    );

    // Clean up old video after a delay
    Future.delayed(const Duration(milliseconds: 500), () {
      oldVideo.pause();
      oldVideo.remove();
    });

    // Preload next video
    _nextVideo = null;
    _preloadNextVideo();

    setState(() {});
  }

  @override
  void dispose() {
    _currentVideo.pause();
    _currentVideo.remove();
    _nextVideo?.pause();
    _nextVideo?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
