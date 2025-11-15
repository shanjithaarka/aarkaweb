import 'package:aarkaweb/core/app_bloc.dart';
import 'package:aarkaweb/resources/app_assets.dart';
import 'package:aarkaweb/resources/app_constants.dart';
import 'package:aarkaweb/resources/app_theme.dart';
import 'package:aarkaweb/resources/constants/strings.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:go_router/go_router.dart';

class AppBarContent extends StatelessWidget {
  const AppBarContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = isMobileView(context);
    final appBarFontColor =
        AppTheme.isDarkMode(context)
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).colorScheme.primary;
    SelectableText aarkaText = SelectableText(
      AppStrings.aarka,
      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.bold,
        letterSpacing: 8,
        color: appBarFontColor,
        fontSize: isMobile ? 20 : 32,
      ),
    );

    if (isMobile) {
      // ✅ MOBILE: stack vertically and shrink text
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [aarkaText],
      );
    }

    // ✅ DESKTOP/TABLET
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Company Name
        aarkaText,

        const SizedBox(height: 8),

        // Navigation Menu
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MenuItem(AppStrings.home, () {
              context.go('/');
            }),
            MenuItem(AppStrings.aboutUs, () {
              context.go('/about');
            }),
            // MenuItem("Projects", () {}),
            MenuItem(AppStrings.packages, () {
              context.go('/packages');
            }),
            MenuItem(AppStrings.contact, () {
              context.go('/contact');
            }),
          ],
        ),
      ],
    );
  }
}

class MenuItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const MenuItem(this.title, this.onTap, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.all(Radius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color:
                AppTheme.isDarkMode(context)
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

// ✅ Responsive AppBar
AppBar buildAppBar(BuildContext context) {
  final isMobile = isMobileView(context);
  final toolbarHeight =
      isMobile
          ? getHeight(context, percent: 10)
          : getHeight(context, percent: 15);
  return AppBar(
    actionsPadding: EdgeInsets.only(right: 20),
    leadingWidth: isMobile ? 60 : 100,

    leading: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color:
                  AppTheme.isDarkMode(context)
                      ? Theme.of(context).colorScheme.onPrimary
                      : Colors.transparent,
            ),

            child: SvgPicture.asset(
              AppAssets.logoPath,
              height: isMobile ? 30 : 40,
            ),
          ),
        ],
      ),
    ),
    centerTitle: true,
    toolbarHeight: toolbarHeight,
    title: const AppBarContent(),
    actions: [
      ThemeSwitch(toolbarHeight: toolbarHeight, isMobile: isMobile),
      SizedBox(width: isMobile ? 8 : 16),
      if (!isMobile)
        IconButton(
          tooltip: AppStrings.login,
          onPressed: () {},
          icon: const Icon(Icons.login, size: AppConstants.iconSizeLarge),
        )
      else
        // Mobile Menu (Hamburger)
        Builder(
          builder:
              (context) => IconButton(
                icon: const Icon(Icons.menu, size: AppConstants.iconSizeLarge),
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
              ),
        ),
    ],
  );
}

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({
    super.key,
    required this.toolbarHeight,
    required this.isMobile,
  });
  final double toolbarHeight;
  final bool isMobile;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      buildWhen:
          (previous, current) => previous.isDarkMode != current.isDarkMode,
      builder: (context, state) {
        final isDarkMode = state.isDarkMode;
        return Tooltip(
          message: isDarkMode ? AppStrings.lightMode : AppStrings.darkMode,
          child: AnimatedToggleSwitch<bool>.dual(
            current: isDarkMode,
            first: false,
            second: true,
            spacing: 2,
            indicatorSize: Size.fromWidth(isMobile ? 20 : 24),
            style: ToggleStyle(
              borderColor: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.shadow,
                  spreadRadius: 0.25,
                  blurRadius: 0.5,
                ),
              ],
            ),
            borderWidth: 0.25,
            height: isMobile ? 24 : 28,
            onChanged: (b) {
              context.read<AppBloc>().add(const ToggleDarkModeEvent());
            },
            styleBuilder:
                (isDark) => ToggleStyle(
                  backgroundColor:
                      Theme.of(context).colorScheme.surfaceContainerHighest,
                  indicatorColor:
                      isDark
                          ? Theme.of(context).colorScheme.inverseSurface
                          : Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
            iconBuilder:
                (isDark) =>
                    isDark
                        ? Icon(
                          Icons.dark_mode_rounded,
                          color: Theme.of(context).colorScheme.primary,
                          size: isMobile ? 10 : 14,
                        )
                        : Icon(
                          Icons.light_mode_rounded,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: isMobile ? 10 : 14,
                        ),
          ),
        );
      },
    );
  }
}
