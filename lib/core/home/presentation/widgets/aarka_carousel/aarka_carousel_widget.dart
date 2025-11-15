import 'package:aarkaweb/core/home/presentation/widgets/aarka_carousel/hover_animated_container.dart';
import 'package:aarkaweb/core/home/presentation/widgets/aarka_carousel/hover_animated_image.dart';
import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

class AarkaCarousel extends StatefulWidget {
  const AarkaCarousel({super.key});
  @override
  State<AarkaCarousel> createState() => _AarkaCarouselState();
}

class _AarkaCarouselState extends State<AarkaCarousel> {
  bool isHoveredCard1 = false;

  @override
  Widget build(BuildContext context) {
    final heightFlex =
        isMobileView(context) || isTabletView(context) ? 30.0 : 50.0;
    final contentHeight = MediaQuery.of(context).size.height * heightFlex / 100;

    return SizedBox(
      height: contentHeight,

      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 1,
                  child: HoverAnimatedContainer(
                    heightFlex: heightFlex,
                    child: Image.asset(
                      AppAssets.goldenApartmentImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (!isMobileView(context))
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: contentHeight,
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [Colors.white, Color.fromARGB(0, 80, 40, 80)],
                          radius: 1.5,
                          center: Alignment.topCenter,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.surface,
                          width: 0.5,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: HoverAnimatedImage(height: contentHeight),
                    ),
                  ),
                Expanded(
                  flex: 1,
                  child: HoverAnimatedContainer(
                    heightFlex: heightFlex,
                    child: Image.asset(
                      AppAssets.goldenCholapuramImage,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
