import 'dart:math' as math;
import 'dart:async';
import 'package:flutter/material.dart';

class AnimatedBackgroundContainer extends StatefulWidget {
  final Widget child;
  final Duration changeInterval;
  final Duration animationDuration;
  final Curve curve;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final List<Color>? initialColors;
  const AnimatedBackgroundContainer({
    Key? key,
    required this.child,
    this.changeInterval = const Duration(seconds: 3),
    this.animationDuration = const Duration(seconds: 2),
    this.curve = Curves.easeInOut,
    this.borderRadius,
    this.width,
    this.height,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.initialColors,
  }) : super(key: key);

  @override
  State<AnimatedBackgroundContainer> createState() =>
      _AnimatedBackgroundContainerState();
}

class _AnimatedBackgroundContainerState
    extends State<AnimatedBackgroundContainer> {
  late List<Color> _gradientColors =
      widget.initialColors ??
      [
        const Color.fromARGB(255, 0, 17, 71),
        const Color.fromARGB(255, 221, 60, 7),
        const Color.fromARGB(255, 9, 248, 1),
        const Color(0xFF8E54E9),
      ];
  late Timer _timer;
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    // Start a timer to change the gradient colors
    _timer = Timer.periodic(widget.changeInterval, (timer) {
      setState(() {
        _gradientColors = List.generate(
          4,
          (index) => Color.fromRGBO(
            _random.nextInt(256),
            _random.nextInt(256),
            _random.nextInt(256),
            1,
          ),
        );
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.animationDuration,
      curve: widget.curve,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: widget.begin,
          end: widget.end,
          colors: _gradientColors,
        ),
        borderRadius: widget.borderRadius,
      ),
      width: widget.width,
      height: widget.height,
      child: widget.child,
    );
  }
}
