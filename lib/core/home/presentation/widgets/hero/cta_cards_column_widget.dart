import 'package:aarkaweb/core/commons/glass_container.dart';
import 'package:aarkaweb/resources/constants/strings.dart';
import 'package:aarkaweb/utils/size_helpers.dart';

import './cta_card_widget.dart';
import 'package:flutter/material.dart';

const List<String> rightSideCtaTexts = [
  AppStrings.rightCtaCardText1,
  AppStrings.rightCtaCardText2,
  AppStrings.rightCtaCardText3,
  AppStrings.rightCtaCardText4,
];

const List<String> leftSideCtaTexts = [
  AppStrings.leftCtaCardText1,
  AppStrings.leftCtaCardText2,
  AppStrings.leftCtaCardText3,
  AppStrings.leftCtaCardText4,
];

class CtaCardsColumnWidget extends StatefulWidget {
  const CtaCardsColumnWidget({
    super.key,
    this.isRightSide = false,

    required this.columnHeight,
  });
  final bool isRightSide;

  final double columnHeight;

  @override
  State<CtaCardsColumnWidget> createState() => _CtaCardsColumnWidgetState();
}

class _CtaCardsColumnWidgetState extends State<CtaCardsColumnWidget>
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

    // _slideAnimation = Tween<double>(
    //   begin: -screenWidth, // start completely off-screen
    //   end: 20, // final left position
    // ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _slideAnimation =
        widget.isRightSide
            ? Tween<double>(
              begin: -screenWidth, // start off-screen to the right
              end: 20, // final right position
            ).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
            )
            : Tween<double>(
              begin: -screenWidth, // start off-screen to the left
              end: 20, // final left position
            ).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
            );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cardHeight =
        widget.columnHeight * (isMobileView(context) ? 0.15 : 0.1);
    final cardWidth = cardHeight * 2.5;
    final cardVspacing = cardHeight * (isMobileView(context) ? 0.05 : 0.1);
    return AnimatedBuilder(
      animation: _slideAnimation,
      builder: (context, child) {
        return widget.isRightSide
            ? Positioned(
              right: _slideAnimation.value,
              child: SizedBox(
                height: widget.columnHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: cardVspacing,
                  children: [
                    for (var cardText in rightSideCtaTexts)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: GlassContainer(
                          width: cardWidth,
                          height: cardHeight,
                          borderRadius: 12,
                          child: Center(
                            child: Text(
                              textAlign: TextAlign.center,
                              cardText,
                              style: ctaTextStyle(context),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            )
            : Positioned(
              left: _slideAnimation.value,
              child: SizedBox(
                height: widget.columnHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: cardVspacing,
                  children: [
                    for (var cardText in leftSideCtaTexts)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: GlassContainer(
                          width: cardWidth,
                          height: cardHeight,
                          borderRadius: 12,
                          child: Center(
                            child: Text(
                              textAlign: TextAlign.center,
                              cardText,
                              style: ctaTextStyle(context),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
      },
    );
  }
}
