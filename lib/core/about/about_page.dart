import 'dart:math' as math;

import 'package:aarkaweb/core/commons/app_bar.dart';
import 'package:aarkaweb/core/commons/drawer.dart';
import 'package:aarkaweb/core/commons/footer/footer.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

const String aboutText =
    '''With over 15 years of excellence in the construction and real estate industry, our journey stands as a proud testament to quality, trust, and innovation. Rooted in a second-generation legacy of civil engineering, we bring deep technical expertise, modern design thinking, and time-tested craftsmanship to every project we undertake.''';

const String founderText =
    '''Founded by Mr. Shanjith Kishore, our company has successfully delivered 20+ residential and commercial projects, each reflecting our commitment to architectural precision, aesthetic elegance, and sustainable living.''';

const String missionText =
    '''Our mission is to redefine urban living by creating spaces that blend functionality with beauty, ensuring every project not only meets but exceeds client expectations.''';

const String whyUsText =
    '''Choosing us means partnering with a team that values integrity, transparency, and customer satisfaction above all. Our holistic approach encompasses meticulous planning, innovative design, and flawless execution, ensuring that every project is a masterpiece in its own right.''';

const String welcomeText = '''Welcome to Aarka Projects,
    where your vision of the perfect home or commercial space becomes a reality.
    With a legacy of excellence and a passion for innovation,
    we are dedicated to crafting spaces that inspire and endure.
    We believe every structure is more than just concrete and steel — it’s a vision brought to life. 
    Whether it’s premium villas, modern apartments, or commercial landmarks,
    we strive to create spaces that inspire living, elevate comfort, and build lasting value for our clients.
    Driven by passion and powered by experience, we continue to shape skylines and craft homes that stand the test of time.''';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: buildAppBar(context),
      endDrawer: endDrawer(context),
      body:
          isMobileView(context)
              ? AboutPageMobile()
              : isTabletView(context)
              ? AboutPageTablet()
              : AboutPageDesktop(),
    );
  }
}

class AboutPageMobile extends StatelessWidget {
  const AboutPageMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    double widthPercent(double percent, {double? min, double? max}) {
      var value = getWidth(context, percent: percent);
      if (min != null) {
        value = math.max(min, value);
      }
      if (max != null) {
        value = math.min(max, value);
      }
      return value;
    }

    double heightPercent(double percent, {double? min, double? max}) {
      var value = getHeight(context, percent: percent);
      if (min != null) {
        value = math.max(min, value);
      }
      if (max != null) {
        value = math.min(max, value);
      }
      return value;
    }

    final double listVerticalPadding = heightPercent(6, min: 36, max: 88);
    final double horizontalPagePadding = widthPercent(7.5, min: 16, max: 32);
    final double heroPadding = heightPercent(4.4, min: 24, max: 48);
    final double sectionSpacing = heightPercent(5.4, min: 32, max: 72);
    final double dividerSpacing = heightPercent(3.6, min: 24, max: 56);
    final double smallGap = heightPercent(2, min: 12, max: 24);
    final double mediumGap = heightPercent(3, min: 18, max: 36);
    final double largeGap = heightPercent(4.2, min: 24, max: 48);

    return ListView(
      padding: EdgeInsets.symmetric(vertical: listVerticalPadding),
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPagePadding),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPagePadding,
              vertical: heroPadding,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer.withAlpha(242),
                  colorScheme.surface.withAlpha(250),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  blurRadius: 36,
                  offset: const Offset(0, 18),
                  color: theme.shadowColor.withAlpha(31),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'About Us',
                  style: (textTheme.headlineMedium ??
                          textTheme.headlineLarge ??
                          const TextStyle())
                      .copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                SizedBox(height: smallGap),
                SelectableText(
                  aboutText,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onPrimaryContainer.withAlpha(230),
                    height: 1.6,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: largeGap),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: widthPercent(4, min: 12, max: 20),
                  runSpacing: heightPercent(2.8, min: 16, max: 32),
                  children: [
                    _MetricCard(
                      value: '15+ Years',
                      label: 'Legacy of excellence in civil engineering',
                      isMobile: true,
                    ),
                    _MetricCard(
                      value: '20+ Projects',
                      label: 'Residential and commercial landmarks delivered',
                      isMobile: true,
                    ),
                    _MetricCard(
                      value: 'Design-First',
                      label:
                          'Craftsmanship that pairs innovation with practicality',
                      isMobile: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: sectionSpacing),
        Center(
          child: Container(
            width: widthPercent(92, min: 260, max: 520),
            padding: EdgeInsets.all(heightPercent(4.8, min: 24, max: 44)),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withAlpha(179),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: colorScheme.outline.withAlpha(31)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'Founder',
                  style: textTheme.headlineSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: mediumGap),
                SelectableText(
                  founderText,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface.withAlpha(209),
                    height: 1.6,
                  ),
                ),
                SizedBox(height: mediumGap),
                SelectableText(
                  missionText,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withAlpha(191),
                    height: 1.6,
                  ),
                ),
                SizedBox(height: largeGap),
              ],
            ),
          ),
        ),
        SizedBox(height: dividerSpacing),
        Center(
          child: Container(
            width: widthPercent(94, min: 260, max: 540),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPagePadding,
              vertical: heightPercent(4.2, min: 24, max: 44),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'Why Choose Us',
                  style: textTheme.headlineSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: mediumGap),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: widthPercent(3.5, min: 12, max: 20),
                  runSpacing: heightPercent(2.6, min: 18, max: 32),
                  children: const [
                    _AboutDetailCard(
                      icon: Icons.auto_awesome,
                      title: 'Thoughtful Design',
                      body:
                          'Architecture that balances utility with elegance for every project we undertake.',
                    ),
                    _AboutDetailCard(
                      icon: Icons.handshake_outlined,
                      title: 'Trusted Partnerships',
                      body:
                          'Transparent execution and consistent communication keep clients involved at every step.',
                    ),
                    _AboutDetailCard(
                      icon: Icons.public,
                      title: 'Sustainable Footprint',
                      body:
                          'Responsible material choices and energy-efficient practices for long-term value.',
                    ),
                    _AboutDetailCard(
                      icon: Icons.home_work_outlined,
                      title: 'Comprehensive Delivery',
                      body:
                          'From planning to handover, our multidisciplinary team ensures flawless delivery.',
                    ),
                  ],
                ),
                SizedBox(height: largeGap),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: widthPercent(3.5, min: 12, max: 20),
                  runSpacing: heightPercent(2.6, min: 18, max: 32),
                  children: const [
                    _NarrativeHighlightCard(
                      icon: Icons.landscape_outlined,
                      title: 'Our Client Promise',
                      body: whyUsText,
                    ),
                    _NarrativeHighlightCard(
                      icon: Icons.apartment_outlined,
                      title: 'Welcome To Aarka',
                      body: welcomeText,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: heightPercent(9, min: 52, max: 108)),
        const Footer(),
      ],
    );
  }
}

class AboutPageTablet extends StatelessWidget {
  const AboutPageTablet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    double widthPercent(double percent, {double? min, double? max}) {
      var value = getWidth(context, percent: percent);
      if (min != null) {
        value = math.max(min, value);
      }
      if (max != null) {
        value = math.min(max, value);
      }
      return value;
    }

    double heightPercent(double percent, {double? min, double? max}) {
      var value = getHeight(context, percent: percent);
      if (min != null) {
        value = math.max(min, value);
      }
      if (max != null) {
        value = math.min(max, value);
      }
      return value;
    }

    final double listVerticalPadding = heightPercent(7, min: 42, max: 104);
    final double sectionSpacing = heightPercent(6.2, min: 36, max: 84);
    final double dividerSpacing = heightPercent(4, min: 28, max: 64);
    final double horizontalPagePadding = widthPercent(6.5, min: 28, max: 64);
    final double heroVerticalPadding = heightPercent(5.6, min: 32, max: 68);
    final double smallGap = heightPercent(2.1, min: 12, max: 26);
    final double mediumGap = heightPercent(3.2, min: 18, max: 36);
    final double largeGap = heightPercent(4.4, min: 24, max: 50);

    Widget wrapContent(Widget child) {
      return Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: widthPercent(92, min: 720, max: 980),
          ),
          child: child,
        ),
      );
    }

    return ListView(
      padding: EdgeInsets.symmetric(vertical: listVerticalPadding),
      children: [
        wrapContent(
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPagePadding,
              vertical: heroVerticalPadding,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer.withAlpha(242),
                  colorScheme.surface.withAlpha(250),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  blurRadius: 38,
                  offset: const Offset(0, 20),
                  color: theme.shadowColor.withAlpha(31),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'About Us',
                  style: (textTheme.displaySmall ??
                          textTheme.headlineLarge ??
                          const TextStyle())
                      .copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                SizedBox(height: smallGap),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: widthPercent(70, min: 520, max: 720),
                  ),
                  child: SelectableText(
                    aboutText,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onPrimaryContainer.withAlpha(230),
                      height: 1.6,
                    ),
                  ),
                ),
                SizedBox(height: largeGap),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: widthPercent(3.5, min: 14, max: 24),
                  runSpacing: heightPercent(2.6, min: 16, max: 30),
                  children: [
                    _MetricCard(
                      value: '15+ Years',
                      label: 'Legacy of excellence in civil engineering',
                    ),
                    _MetricCard(
                      value: '20+ Projects',
                      label: 'Residential and commercial landmarks delivered',
                    ),
                    _MetricCard(
                      value: 'Design-First',
                      label:
                          'Craftsmanship that pairs innovation with practicality',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: sectionSpacing),
        _buildSectionDivider(context, widthPercent(9, min: 72, max: 132)),
        SizedBox(height: dividerSpacing),
        wrapContent(
          Container(
            padding: EdgeInsets.all(heightPercent(5, min: 32, max: 60)),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withAlpha(179),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: colorScheme.outline.withAlpha(31)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'Founder',
                  style: textTheme.headlineMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: mediumGap),
                SelectableText(
                  founderText,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface.withAlpha(209),
                    height: 1.6,
                  ),
                ),
                SizedBox(height: mediumGap),
                SelectableText(
                  missionText,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withAlpha(191),
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: sectionSpacing),
        wrapContent(
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SelectableText(
                'Why Choose Us',
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: mediumGap),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: widthPercent(4, min: 16, max: 28),
                runSpacing: heightPercent(3, min: 20, max: 36),
                children: const [
                  _AboutDetailCard(
                    icon: Icons.auto_awesome,
                    title: 'Thoughtful Design',
                    body:
                        'Architecture that balances utility with elegance for every project we undertake.',
                  ),
                  _AboutDetailCard(
                    icon: Icons.handshake_outlined,
                    title: 'Trusted Partnerships',
                    body:
                        'Transparent execution and consistent communication keep clients involved at every step.',
                  ),
                  _AboutDetailCard(
                    icon: Icons.public,
                    title: 'Sustainable Footprint',
                    body:
                        'Responsible material choices and energy-efficient practices for long-term value.',
                  ),
                  _AboutDetailCard(
                    icon: Icons.home_work_outlined,
                    title: 'Comprehensive Delivery',
                    body:
                        'From planning to handover, our multidisciplinary team ensures flawless delivery.',
                  ),
                ],
              ),
              SizedBox(height: largeGap),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: widthPercent(4, min: 16, max: 28),
                runSpacing: heightPercent(3, min: 20, max: 36),
                children: const [
                  _NarrativeHighlightCard(
                    icon: Icons.landscape_outlined,
                    title: 'Our Client Promise',
                    body: whyUsText,
                  ),
                  _NarrativeHighlightCard(
                    icon: Icons.apartment_outlined,
                    title: 'Welcome To Aarka',
                    body: welcomeText,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: heightPercent(9.5, min: 60, max: 120)),
        const Footer(),
      ],
    );
  }
}

class AboutPageDesktop extends StatelessWidget {
  const AboutPageDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    double widthPercent(double percent, {double? min, double? max}) {
      var value = getWidth(context, percent: percent);
      if (min != null) {
        value = math.max(min, value);
      }
      if (max != null) {
        value = math.min(max, value);
      }
      return value;
    }

    double heightPercent(double percent, {double? min, double? max}) {
      var value = getHeight(context, percent: percent);
      if (min != null) {
        value = math.max(min, value);
      }
      if (max != null) {
        value = math.min(max, value);
      }
      return value;
    }

    final double listVerticalPadding = heightPercent(8, min: 48, max: 120);
    final double sectionSpacing = heightPercent(7, min: 40, max: 96);
    final double dividerSpacing = heightPercent(4, min: 24, max: 64);
    final double horizontalPagePadding = widthPercent(6, min: 32, max: 72);
    final double smallGap = heightPercent(2.2, min: 12, max: 28);
    final double mediumGap = heightPercent(3.2, min: 18, max: 40);
    final double largeGap = heightPercent(4.6, min: 24, max: 56);

    Widget wrapContent(Widget child) {
      return Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: widthPercent(90, min: 760, max: 1100),
          ),
          child: child,
        ),
      );
    }

    Widget buildMetric(String value, String label) {
      return _MetricCard(value: value, label: label);
    }

    return ListView(
      padding: EdgeInsets.symmetric(vertical: listVerticalPadding),
      children: [
        wrapContent(
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPagePadding,
              vertical: heightPercent(7, min: 40, max: 80),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer.withAlpha(242),
                  colorScheme.surface.withAlpha(250),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  blurRadius: 40,
                  offset: const Offset(0, 24),
                  color: theme.shadowColor.withAlpha(31),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'About Us',
                  style: (textTheme.displaySmall ??
                          textTheme.headlineLarge ??
                          const TextStyle())
                      .copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                SizedBox(height: smallGap),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: widthPercent(60, min: 420, max: 680),
                  ),
                  child: SelectableText(
                    aboutText,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onPrimaryContainer.withAlpha(230),
                      height: 1.6,
                    ),
                    textAlign: TextAlign.start,
                    maxLines: 8,
                  ),
                ),
                SizedBox(height: largeGap),
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  children: [
                    buildMetric(
                      '15+ Years',
                      'Legacy of excellence in civil engineering',
                    ),
                    buildMetric(
                      '20+ Projects',
                      'Residential and commercial landmarks delivered',
                    ),
                    buildMetric(
                      'Design-First',
                      'Craftsmanship that pairs innovation with practicality',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: sectionSpacing),
        _buildSectionDivider(context, widthPercent(8, min: 64, max: 128)),
        SizedBox(height: dividerSpacing),
        wrapContent(
          Container(
            padding: EdgeInsets.all(heightPercent(5.2, min: 28, max: 64)),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withAlpha(179),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: colorScheme.outline.withAlpha(31)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  'Founder',
                  style: textTheme.headlineMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: mediumGap),
                SelectableText(
                  founderText,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface.withAlpha(209),
                    height: 1.6,
                  ),
                  textAlign: TextAlign.start,
                  maxLines: 3,
                ),
                SizedBox(height: mediumGap),
                SelectableText(
                  missionText,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withAlpha(191),
                    height: 1.6,
                  ),
                  textAlign: TextAlign.start,
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: sectionSpacing),
        wrapContent(
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SelectableText(
                'Why Choose Us',
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: mediumGap),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                children: const [
                  _AboutDetailCard(
                    icon: Icons.auto_awesome,
                    title: 'Thoughtful Design',
                    body:
                        'Architecture that balances utility with elegance for every project we undertake.',
                  ),
                  _AboutDetailCard(
                    icon: Icons.handshake_outlined,
                    title: 'Trusted Partnerships',
                    body:
                        'Transparent execution and consistent communication keep clients involved at every step.',
                  ),
                  _AboutDetailCard(
                    icon: Icons.public,
                    title: 'Sustainable Footprint',
                    body:
                        'Responsible material choices and energy-efficient practices for long-term value.',
                  ),
                  _AboutDetailCard(
                    icon: Icons.home_work_outlined,
                    title: 'Comprehensive Delivery',
                    body:
                        'From planning to handover, our multidisciplinary team ensures flawless delivery.',
                  ),
                ],
              ),
              SizedBox(height: largeGap),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                children: const [
                  _NarrativeHighlightCard(
                    icon: Icons.landscape_outlined,
                    title: 'Our Client Promise',
                    body: whyUsText,
                  ),
                  _NarrativeHighlightCard(
                    icon: Icons.apartment_outlined,
                    title: 'Welcome To Aarka',
                    body: welcomeText,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: heightPercent(10, min: 64, max: 132)),
        const Footer(),
      ],
    );
  }
}

Widget _buildSectionDivider(BuildContext context, double width) {
  final colorScheme = Theme.of(context).colorScheme;
  return Center(
    child: Container(
      width: width,
      height: 2,
      decoration: BoxDecoration(
        color: colorScheme.outlineVariant,
        borderRadius: BorderRadius.circular(2),
      ),
    ),
  );
}

class _NarrativeHighlightCard extends StatelessWidget {
  const _NarrativeHighlightCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final double cardWidth = () {
      var value = getWidth(context, percent: 42);
      value = math.max(320, value);
      value = math.min(520, value);
      return value;
    }();

    final double horizontalPadding = math.max(
      24,
      getWidth(context, percent: 2.2),
    );
    final double verticalPadding = math.max(
      26,
      getHeight(context, percent: 3.4),
    );
    final double headerSpacing = math.max(12, getHeight(context, percent: 1.6));

    return SizedBox(
      width: cardWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colorScheme.secondaryContainer.withAlpha(235),
              colorScheme.surfaceContainerHighest.withAlpha(179),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: colorScheme.outline.withAlpha(31)),
          boxShadow: [
            BoxShadow(
              blurRadius: 28,
              offset: const Offset(0, 18),
              color: theme.shadowColor.withAlpha(25),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: colorScheme.primary, size: 30),
                  SizedBox(width: math.max(10, getWidth(context, percent: 1))),
                  SelectableText(
                    title,
                    style: textTheme.titleLarge?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: headerSpacing),
              SelectableText(
                body,
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSecondaryContainer.withAlpha(220),
                  height: 1.65,
                  letterSpacing: 0.2,
                ),
                textAlign: TextAlign.start,
                maxLines: 12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatefulWidget {
  const _MetricCard({
    required this.value,
    required this.label,
    this.isMobile = false,
  });

  final String value;
  final String label;
  final bool isMobile;

  @override
  State<_MetricCard> createState() => _MetricCardState();
}

class _MetricCardState extends State<_MetricCard> {
  bool _isInteracting = false;

  void _setInteraction(bool value) {
    if (_isInteracting == value) {
      return;
    }
    setState(() => _isInteracting = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final double cardWidth = () {
      var value = getWidth(context, percent: 22);
      value = math.max(180, value);
      value = math.min(260, value);
      return value;
    }();

    final double cardHeight = () {
      var value = getHeight(context, percent: 24);
      value = math.max(160, value);
      value = math.min(220, value);
      return value;
    }();

    final TextStyle headingStyle =
        widget.isMobile
            ? textTheme.headlineMedium!.copyWith(
              color: colorScheme.primary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            )
            : textTheme.headlineMedium!.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            );

    final TextStyle labelStyle =
        widget.isMobile
            ? textTheme.bodyLarge!.copyWith(
              color: colorScheme.onSurface.withAlpha(184),
              fontSize: 12,
              height: 1.4,
            )
            : textTheme.bodyLarge!.copyWith(
              color: colorScheme.onSurface.withAlpha(184),
              height: 1.4,
            );

    final double horizontalPadding = math.max(
      20,
      getWidth(context, percent: 1.8),
    );
    final double verticalPadding = math.max(
      18,
      getHeight(context, percent: 2.4),
    );
    final double labelSpacing = math.max(6, getHeight(context, percent: 0.8));

    final List<BoxShadow> shadows =
        _isInteracting
            ? [
              BoxShadow(
                blurRadius: 26,
                offset: const Offset(0, 20),
                color: theme.shadowColor.withAlpha(46),
              ),
            ]
            : [
              BoxShadow(
                blurRadius: 18,
                offset: const Offset(0, 12),
                color: theme.shadowColor.withOpacity(0.1),
              ),
            ];

    return SizedBox(
      width: cardWidth,
      height: cardHeight,
      child: MouseRegion(
        onEnter: (_) => _setInteraction(true),
        onExit: (_) => _setInteraction(false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => _setInteraction(true),
          onTapUp: (_) => _setInteraction(false),
          onTapCancel: () => _setInteraction(false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            transform:
                Matrix4.identity()..translate(0.0, _isInteracting ? -8.0 : 0.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withAlpha(115),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: colorScheme.outline.withAlpha(46)),
              boxShadow: shadows,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(widget.value, style: headingStyle),
                SizedBox(height: labelSpacing),
                Text(
                  widget.label,
                  style: labelStyle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutDetailCard extends StatelessWidget {
  const _AboutDetailCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final double cardWidth = () {
      var value = getWidth(context, percent: 24);
      value = math.max(220, value);
      value = math.min(320, value);
      return value;
    }();

    final double horizontalPadding = math.max(
      20,
      getWidth(context, percent: 1.6),
    );
    final double verticalPadding = math.max(
      22,
      getHeight(context, percent: 2.6),
    );
    final double gapAfterIcon = math.max(12, getHeight(context, percent: 1.6));
    final double gapAfterTitle = math.max(10, getHeight(context, percent: 1.4));

    return SizedBox(
      width: cardWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest.withAlpha(115),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorScheme.outline.withAlpha(31)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 32, color: colorScheme.primary),
              SizedBox(height: gapAfterIcon),
              SelectableText(
                title,
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: gapAfterTitle),
              Text(
                body,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withAlpha(191),
                  height: 1.6,
                ),
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
