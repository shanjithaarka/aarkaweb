import 'package:aarkaweb/core/commons/animated_background_container.dart';
import 'package:aarkaweb/core/home/presentation/home/aarka_3d_viewer.dart';
import 'package:aarkaweb/core/home/presentation/home/home_bloc.dart';
import 'package:aarkaweb/core/home/presentation/widgets/hero/company_slogan_anim_text.dart';
import 'package:aarkaweb/core/home/presentation/widgets/hero/cta_cards_column_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/hero/new_video_player_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/hero/optimized_hero_video_widget.dart';
import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final double heightFlex =
        isMobileView(context)
            ? 30
            : isTabletView(context)
            ? 50
            : 85;
    final contentHeight = getHeight(context, percent: heightFlex);

    // Define logo size & position
    final logoSize =
        isMobileView(context) ? 60.0 : (isTabletView(context) ? 80.0 : 100.0);

    return Hero(
      tag: "hero_widget",
      child: BlocBuilder<HomeBloc, HomeState>(
        bloc: context.read<HomeBloc>(),
        buildWhen:
            (previous, current) =>
                previous.isVideoInitialized != current.isVideoInitialized,
        builder: (context, state) {
          return AnimatedBackgroundContainer(
            initialColors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.secondary,
              Theme.of(context).colorScheme.tertiary,
              Theme.of(context).colorScheme.primaryContainer,
              Theme.of(context).colorScheme.secondaryContainer,
              Theme.of(context).colorScheme.tertiaryContainer,
            ],
            height: contentHeight,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Background content
                SizedBox(
                  height: contentHeight,
                  // child: OptimizedHeroVideoWidget(),
                  child: NewVideoPlayerWidget(),
                ),

                // Sliding CTA card
                Center(
                  child: SizedBox(
                    height: logoSize,
                    width: logoSize,
                    child: Aarka3dViewer(
                      modelSrc: AppAssets.logoGlbModel,
                      shouldAutoRotate: true,
                    ),
                  ),
                ),

                CtaCardsColumnWidget(columnHeight: contentHeight),

                CompanySloganAnimText(
                  startTop: -logoSize, // off-screen
                  endTop: logoSize * 4,
                  contentHeight: contentHeight,

                  // sloganEndTop,
                ),

                CtaCardsColumnWidget(
                  isRightSide: true,
                  columnHeight: contentHeight,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
