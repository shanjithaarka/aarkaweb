import 'package:aarkaweb/core/home/presentation/home/aarka_3d_viewer.dart';
import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/resources/app_constants.dart';
import 'package:aarkaweb/resources/app_theme.dart';
import 'package:aarkaweb/resources/constants/strings.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

class PropertyEntranceWidget extends StatefulWidget {
  const PropertyEntranceWidget({super.key});

  @override
  State<PropertyEntranceWidget> createState() => _PropertyEntranceWidgetState();
}

class _PropertyEntranceWidgetState extends State<PropertyEntranceWidget> {
  double scale = 1.0;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = isMobileView(context);
    final bool isTablet = isTabletView(context);
    final bool isDesktop = !isMobile && !isTablet;
    final heightFlex =
        isMobile
            ? 70.0
            : isTablet
            ? 70.0
            : 60.0;
    final contentHeight = MediaQuery.of(context).size.height * heightFlex / 100;
    final Color fontColor =
        AppTheme.isDarkMode(context)
            ? Theme.of(context).colorScheme.inverseSurface
            : Theme.of(context).colorScheme.primary;
    return Column(
      children: [
        SizedBox(
          height: contentHeight,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.025),
            decoration: BoxDecoration(
              gradient: RadialGradient(
                // begin: Alignment.topLeft,
                // end: Alignment.bottomRight,
                radius: 1.75,
                colors: [
                  AppConstants.guestColor,
                  Theme.of(context).colorScheme.surface,
                  // Color.fromARGB(255, 0, 0, 0),
                ],
              ),
              borderRadius: BorderRadius.circular(AppConstants.radiusMD),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withAlpha(70),
                  // Colors.black,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child:
                (isDesktop)
                    ? Stack(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Stack(
                                  children: [
                                    Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: width * 0.02,
                                            left: width * 0.04,
                                          ),
                                          child: SelectableText(
                                            AppStrings
                                                .tourYourDreamDynastyVirtuallyToday,
                                            style: TextStyle(
                                              fontSize: 32,
                                              fontWeight: FontWeight.bold,
                                              color: fontColor,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),

                                        Expanded(
                                          child: Image.asset(
                                            AppAssets.engineersImage,
                                            fit: BoxFit.scaleDown,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(flex: 2, child: Container()),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(flex: 1, child: Container()),
                            Expanded(
                              flex: 3,
                              child: BuildingEntranceWidget(
                                heightFlex: heightFlex,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                    : Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Image.asset(AppAssets.engineersImage),
                              ),
                              Expanded(
                                flex: 1,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: SelectableText(
                                    AppStrings
                                        .tourYourDreamDynastyVirtuallyToday,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: fontColor,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        BuildingEntranceWidget(heightFlex: heightFlex),
                      ],
                    ),
          ),
        ),
      ],
    );
  }
}

class BuildingEntranceWidget extends StatelessWidget {
  const BuildingEntranceWidget({super.key, required this.heightFlex});
  final double heightFlex;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Aarka3dViewer(
        modelSrc: AppAssets.apartmentEntranceWithRoom,
        isMobileView: isMobileView(context),
        isTabletView: isTabletView(context),
      ),
    );
  }
}
