import 'package:aarkaweb/core/commons/glass_container.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

// const TextStyle ctaTextStyle = TextStyle(
//   fontWeight: FontWeight.bold,
//   fontSize: 18,
// );

TextStyle ctaTextStyle(BuildContext context) {
  final fontSize =
      isMobileView(context) ? 8.0 : (isTabletView(context) ? 12.0 : 16.0);
  return Theme.of(context).textTheme.bodyMedium!.copyWith(
    fontWeight: FontWeight.w900,
    fontSize: fontSize,
    color: Theme.of(context).colorScheme.onInverseSurface,
  );
}

class CtaCardWidget extends StatefulWidget {
  const CtaCardWidget({
    super.key,
    required this.index,
    required this.ctaText,
    this.isRightSide = false,
    this.isMobileView = false,
    this.isTabletView = false,
  });

  final int index;
  final String ctaText;
  final bool isRightSide;
  final bool isMobileView;
  final bool isTabletView;

  @override
  State<CtaCardWidget> createState() => _CtaCardWidgetState();
}

class _CtaCardWidgetState extends State<CtaCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    // Slide from far left (-screenWidth) to visible left (e.g., 20 px)
    final screenWidth =
        // MediaQuery.of(context).size.width;
        MediaQueryData.fromWindow(WidgetsBinding.instance.window).size.width;

    _slideAnimation = Tween<double>(
      begin: -screenWidth, // start completely off-screen
      end: 20, // final left position
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final fontSize =
    //     widget.isMobileView ? 8.0 : (widget.isTabletView ? 12.0 : 16.0);
    final cardHeight = MediaQuery.of(context).size.height * 0.05;
    final cardWidth = MediaQuery.of(context).size.width * 0.25;
    return AnimatedBuilder(
      animation: _slideAnimation,
      builder: (context, child) {
        return widget.isRightSide
            ? Positioned(
              top: widget.index * cardHeight,
              right: _slideAnimation.value,
              child: GlassContainer(
                width: cardWidth,
                height: cardHeight,
                child: Center(
                  child: Text(
                    widget.ctaText,
                    style: ctaTextStyle(context),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            )
            : Positioned(
              top: widget.index * cardHeight,
              left: _slideAnimation.value,
              child: GlassContainer(
                width: cardWidth,
                height: cardHeight,
                child: Center(
                  child: Text(
                    widget.ctaText,
                    style: ctaTextStyle(context),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
      },
    );
  }
}
