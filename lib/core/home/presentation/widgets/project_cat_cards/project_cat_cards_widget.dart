import 'package:aarkaweb/core/commons/glass_container.dart';
import 'package:aarkaweb/core/home/presentation/widgets/project_cat_cards/agentiq_stacked_list.dart';
import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/resources/app_theme.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:dartz/dartz.dart' hide State;
import 'package:flutter/material.dart';

const String projectCatCardsBaseImgPath = "images/cat_card_images/";

List<Tuple4<String, String, String, String>> projectCatCards = [
  Tuple4(
    "Metropolis Monoliths",
    "Large-scale residential, commercial, or mixed-use developments within major metropolitan and capital cities.",
    "High-density urban projects, skyscraper complexes, and central business district developments.",
    "${projectCatCardsBaseImgPath}${AppAssets.monolithsImage}",
  ),
  Tuple4(
    "Siren's Shoreline Estates",
    "Ultra-luxury villas and mansions with prime waterfront access, such as beach view, sea view, or lakefront locations.",
    "Exclusive coastal properties and private island residences.",
    "${projectCatCardsBaseImgPath}${AppAssets.sirensImage}",
  ),
  Tuple4(
    "The Emerald Baronies",
    "Private luxury bungalows, lodges, and exclusive retreats nestled in forests, mountains, or high-value tourist destinations away from city centers.",
    "Secluded mountain chalets, private safari lodges, and vineyard estates.",
    "${projectCatCardsBaseImgPath}${AppAssets.emeraldImage}",
  ),
  Tuple4(
    "Celestial Sky-Dwellings",
    "Premium, often technologically advanced or architecturally significant apartments, condos, and penthouses designed for sophisticated urban living.",
    "Penthouses, duplex apartments, and luxury high-rise units that offer panoramic city views.",
    "${projectCatCardsBaseImgPath}${AppAssets.celestialImage}",
  ),
  Tuple4(
    "Arcadian Hamlet Homes",
    "Beautiful, smart, and often sustainable homes in village, suburban, or semi-rural settings, blending modern convenience with pastoral charm.",
    "Gated communities outside the city, farm-to-table developments, and smart village projects.",
    "${projectCatCardsBaseImgPath}${AppAssets.arcadianImage}",
  ),
  // Tuple4(
  //   "The Industrial Forge",
  //   "Essential, large-scale industrial and logistics properties like mega-warehouses, advanced manufacturing hubs, and crucial distribution centers.",
  //   "Industrial parks, logistics hubs near ports/rail, and fulfillment centers.",
  //   "${projectCatCardsBaseImgPath}${AppAssets.industrialForgeImage}",
  // ),
];

class ProjectCatCardsWidget extends StatelessWidget {
  const ProjectCatCardsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final double heightFlex =
        isMobileView(context) || isTabletView(context) ? 40 : 75;
    final contentHeight = getHeight(context, percent: heightFlex);
    return SizedBox(
      height: contentHeight * 1.25,
      child: AgentiqStackedList(
        itemHeight: contentHeight,
        children: List.generate(
          projectCatCards.length,
          (i) => ProjectCatCard(index: i, cardHeight: contentHeight),
        ),
      ),
    );
  }
}

class ProjectCatCard extends StatelessWidget {
  const ProjectCatCard({
    super.key,
    required this.cardHeight,
    required this.index,
  });
  final int index;
  final double cardHeight;

  @override
  Widget build(BuildContext context) {
    final double cardWidth = getWidth(
      context,
      percent: (100 - ((projectCatCards.length - index) * 3)),
    );
    final Color textColor =
        AppTheme.isDarkMode(context)
            ? Theme.of(context).primaryColor
            : Theme.of(context).colorScheme.surface;
    final double headingFontSize =
        isMobileView(context)
            ? 14
            : isTabletView(context)
            ? 26
            : 32;
    final double subHeadingFontSize =
        isMobileView(context)
            ? 8
            : isTabletView(context)
            ? 12
            : 16;
    final double descFontSize =
        isMobileView(context)
            ? 6
            : isTabletView(context)
            ? 9
            : 10;

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      height: cardHeight,
      width: cardWidth,
      child: Stack(
        children: [
          Positioned(
            right: 4,
            left: 4,
            bottom: 4,
            top: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/${projectCatCards[index].value4}",
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: GlassContainer(
              height: cardHeight * 0.25,
              width: cardWidth * (isMobileView(context) ? 0.8 : 0.4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SelectableText(
                    projectCatCards[index].value1,
                    style: TextStyle(
                      fontSize: headingFontSize,
                      color: textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SelectableText(
                    projectCatCards[index].value3,
                    style: TextStyle(
                      fontSize: subHeadingFontSize,
                      color: textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SelectableText(
                    projectCatCards[index].value2,
                    style: TextStyle(fontSize: descFontSize, color: textColor),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
