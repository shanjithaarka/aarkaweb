import 'package:aarkaweb/core/commons/glass_container.dart';
import 'package:aarkaweb/core/home/presentation/widgets/hero/cta_card_widget.dart';
import 'package:aarkaweb/resources/constants/strings.dart';
import 'package:flutter/material.dart';

class CompanySloganAnimText extends StatefulWidget {
  final double startTop;
  final double endTop;
  final bool isMobileView;
  final bool isTabletView;
  final double contentHeight;

  const CompanySloganAnimText({
    super.key,
    required this.startTop,
    required this.endTop,
    this.isMobileView = false,
    this.isTabletView = false,
    required this.contentHeight,
  });

  @override
  State<CompanySloganAnimText> createState() => _CompanySloganAnimTextState();
}

class _CompanySloganAnimTextState extends State<CompanySloganAnimText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _positionAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );

    _positionAnimation = Tween<double>(
      begin: widget.startTop,
      end:
          widget.contentHeight *
          (widget.isMobileView
              ? 0.6
              : widget.isTabletView
              ? 0.65
              : 0.7),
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
    return AnimatedBuilder(
      animation: _positionAnimation,
      builder: (context, child) {
        return Positioned(
          top: _positionAnimation.value,
          left: 0,
          right: 0,
          child: Center(
            child: GlassContainer(
              height:
                  MediaQuery.of(context).size.height *
                  (widget.isMobileView
                      ? 0.05
                      : widget.isTabletView
                      ? 0.07
                      : 0.1),
              width:
                  MediaQuery.of(context).size.width *
                  (widget.isMobileView
                      ? 0.15
                      : widget.isTabletView
                      ? 0.25
                      : 0.2),
              child: Center(
                child: Text(
                  AppStrings.companySlogan,
                  textAlign: TextAlign.center,
                  style: ctaTextStyle(context),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
