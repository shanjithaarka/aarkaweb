import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

class Aarka3dViewer extends StatefulWidget {
  const Aarka3dViewer({
    super.key,
    required this.modelSrc,
    this.isMobileView = false,
    this.shouldAutoRotate = false,
    this.isTabletView = false,
  });
  final String modelSrc;
  final bool shouldAutoRotate;
  final bool isMobileView;
  final bool isTabletView;

  @override
  State<Aarka3dViewer> createState() => _Aarka3dViewerState();
}

class _Aarka3dViewerState extends State<Aarka3dViewer> {
  Flutter3DController controller = Flutter3DController();
  double rotationY = 0;

  bool isGlbModelLoaded = false;
  Timer? _rotationTimer;

  @override
  void initState() {
    super.initState();

    controller.onModelLoaded.addListener(() {
      if (mounted) {
        debugPrint('model is loaded : ${controller.onModelLoaded.value}');
      }
    });
  }

  @override
  void dispose() {
    _rotationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Flutter3DViewer(
      controller: controller,
      src: "assets/${widget.modelSrc}",
      enableTouch: true,

      activeGestureInterceptor: true,
      progressBarColor: Colors.blue,
      onProgress: (double progressValue) {
        debugPrint('GLB model loading progress : $progressValue');
      },
      onError: (String error) {
        debugPrint('GLB model failed to load : $error');
      },
      onLoad: (String modelAddress) {
        debugPrint('GLB model loaded : $modelAddress');
        if (mounted) {
          if (widget.shouldAutoRotate) {
            setState(() {
              isGlbModelLoaded = true;
            });

            controller.startRotation(rotationSpeed: 25);
          } else {
            final camRadius =
                widget.isMobileView
                    ? 80.0
                    : widget.isTabletView
                    ? 2.0
                    : 0.0;
            controller.setCameraOrbit(10, 90, camRadius);
            controller.setTexture(textureName: "room");
          }
        }
      },
    );
  }
}
