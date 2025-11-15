import 'dart:async';
import 'dart:html' as html;

import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/resources/app_constants.dart';

class Html5PlaylistManager {
  html.VideoElement? _currentVideo;
  html.VideoElement? _nextVideo;
  int _currentIndex = 0;
  bool _isDisposed = false;
  bool _isNextVideoReady = false;

  final List<String> _videoAssets = [
    AppAssets.heroPart1,
    AppAssets.heroPart2,
    AppAssets.heroPart3,
    AppAssets.heroPart4,
    AppAssets.heroPart5,
    AppAssets.heroPart6,
    AppAssets.heroPart7,
  ];

  final double _fastSpeed = 1.25;
  final double _normalSpeed = 1.0;

  StreamController<html.VideoElement>? _videoController;
  Stream<html.VideoElement> get videoStream => _videoController!.stream;

  Html5PlaylistManager() {
    _videoController = StreamController<html.VideoElement>.broadcast();
  }

  Future<void> initialize() async {
    await _loadAndPlay(_currentIndex);
  }

  Future<void> _loadAndPlay(int index) async {
    if (_isDisposed) return;

    _currentIndex = index;
    final asset = _videoAssets[_currentIndex];

    // Create video element
    _currentVideo =
        html.VideoElement()
          ..src = asset
          ..autoplay = true
          ..muted = true
          ..loop = false
          ..playbackRate = _normalSpeed
          ..style.width = '100%'
          ..style.height = '100%'
          ..style.objectFit = 'cover'
          ..setAttribute('playsinline', 'true')
          ..setAttribute('webkit-playsinline', 'true');

    // Listen for video end
    _currentVideo!.onEnded.listen((_) => _onVideoEnded());

    // Listen for playing to update speed
    _currentVideo!.onPlaying.listen((_) => _updatePlaybackSpeed());

    // Notify listeners
    _videoController?.add(_currentVideo!);

    // Start playing
    try {
      await _currentVideo!.play();
    } catch (e) {
      logger.e("Error playing video: $e");
    }

    // Preload next video
    _preloadNextVideo();
  }

  void _preloadNextVideo() {
    final nextIndex = _currentIndex + 1;
    if (nextIndex < _videoAssets.length) {
      final nextAsset = _videoAssets[nextIndex];

      _nextVideo =
          html.VideoElement()
            ..src = nextAsset
            ..muted = true
            ..preload = 'auto'
            ..loop = false;

      // Listen for when next video is ready
      _nextVideo!.onCanPlayThrough.listen((_) {
        _isNextVideoReady = true;
        _updatePlaybackSpeed();
      });

      // Start loading
      _nextVideo!.load();
    }
  }

  void _updatePlaybackSpeed() {
    if (_currentVideo == null) return;

    final targetSpeed = _isNextVideoReady ? _fastSpeed : _normalSpeed;

    if (_currentVideo!.playbackRate != targetSpeed) {
      _currentVideo!.playbackRate = targetSpeed;
    }
  }

  void _onVideoEnded() {
    if (_isDisposed || _currentVideo == null) return;

    final nextIndex = _currentIndex + 1;

    // If next video is ready and exists, play it
    if (_isNextVideoReady &&
        nextIndex < _videoAssets.length &&
        _nextVideo != null) {
      _transitionToNextVideo();
    } else if (nextIndex >= _videoAssets.length) {
      // We've reached the end, loop back to the first video
      _loadAndPlay(0);
    } else {
      // Loop current video until next is ready
      _currentVideo!.currentTime = 0;
      _currentVideo!.play();
    }
  }

  void _transitionToNextVideo() {
    if (_nextVideo == null || _isDisposed) return;

    final nextIndex = _currentIndex + 1;

    // Clean up old video
    final oldVideo = _currentVideo;
    Future.delayed(const Duration(milliseconds: 500), () {
      oldVideo?.pause();
      oldVideo?.remove();
    });

    // Swap videos
    _currentVideo = _nextVideo;
    _currentIndex = nextIndex;
    _isNextVideoReady = false;
    _nextVideo = null;

    // Setup current video
    _currentVideo!
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.objectFit = 'cover'
      ..playbackRate = _normalSpeed
      ..setAttribute('playsinline', 'true')
      ..setAttribute('webkit-playsinline', 'true')
      ..onEnded.listen((_) => _onVideoEnded())
      ..onPlaying.listen((_) => _updatePlaybackSpeed());

    // Notify listeners
    _videoController?.add(_currentVideo!);

    // Play
    _currentVideo!.play();

    // Preload next
    _preloadNextVideo();
  }

  html.VideoElement? get currentVideo => _currentVideo;

  void dispose() {
    _isDisposed = true;
    _currentVideo?.pause();
    _currentVideo?.remove();
    _nextVideo?.pause();
    _nextVideo?.remove();
    _videoController?.close();
  }
}
