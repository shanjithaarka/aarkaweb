import 'package:aarkaweb/core/commons/app_bar.dart';
import 'package:aarkaweb/core/commons/drawer.dart';
import 'package:aarkaweb/core/commons/footer/footer.dart';
import 'package:aarkaweb/core/home/presentation/widgets/chat/simple_chat_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/price_packages/aarka_price_packages_widget.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

SizedBox _spacer({bool isMobile = false, bool isTablet = false}) => SizedBox(
  height:
      isMobile
          ? 16
          : isTablet
          ? 24
          : 32,
);

class PackagesPage extends StatefulWidget {
  const PackagesPage({super.key});

  @override
  State<PackagesPage> createState() => _PackagesPageState();
}

class _PackagesPageState extends State<PackagesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: buildAppBar(context),
      endDrawer: endDrawer(context),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 32),
        children: [
          _heroSection(context),
          _spacer(),
          const _PackagesHighlightSection(),
          _spacer(),
          const AarkaPricePackagesWidget(),
          _spacer(),
          const _ConsultationStrip(),
          _spacer(),
          const SimpleChatWidget(),
          _spacer(),
          const Footer(),
        ],
      ),
    );
  }
}

Widget _heroSection(
  BuildContext context, {
  bool isMobile = false,
  bool isTablet = false,
}) {
  final TextTheme textTheme = Theme.of(context).textTheme;
  final EdgeInsets contentPadding = EdgeInsets.symmetric(
    horizontal:
        isMobile
            ? 8
            : isTablet
            ? 16
            : 24,
    vertical:
        isMobile
            ? 24
            : isTablet
            ? 32
            : 40,
  );

  return Container(
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
    child: Padding(
      padding: contentPadding,
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          SelectableText(
            'Packages & Pricing',
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: isMobile ? TextAlign.left : TextAlign.center,
          ),
          SizedBox(height: isMobile ? 12 : 16),
          SelectableText(
            'Discover transparent, ready-to-build packages that balance design, structure, and cost efficiency. Pick the ideal plan and customise it with our experts.',
            style: textTheme.titleMedium?.copyWith(
              color: Colors.white.withOpacity(0.9),
              height: 1.4,
            ),
            textAlign: isMobile ? TextAlign.left : TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

class _PackagesHighlightSection extends StatelessWidget {
  const _PackagesHighlightSection({
    this.isMobile = false,
    this.isTablet = false,
  });

  final bool isMobile;
  final bool isTablet;

  static const List<_HighlightInfo> _highlights = [
    _HighlightInfo(
      icon: Icons.architecture,
      title: 'Design-Led Planning',
      description:
          'Every package includes architectural, structural, and interior guidance tuned to your project vision.',
    ),
    _HighlightInfo(
      icon: Icons.security,
      title: 'Quality Assured',
      description:
          'Curated material specifications and vetted contractors keep builds on schedule and on budget.',
    ),
    _HighlightInfo(
      icon: Icons.support_agent,
      title: 'Dedicated Support',
      description:
          'Stay connected with project managers and chat support throughout your construction journey.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double cardWidth =
        isMobile
            ? double.infinity
            : isTablet
            ? 240
            : 280;

    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 24,
        runSpacing: 24,
        children:
            _highlights
                .map(
                  (highlight) => _HighlightCard(
                    info: highlight,
                    width: cardWidth,
                    isMobile: isMobile,
                  ),
                )
                .toList(),
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({
    required this.info,
    required this.width,
    this.isMobile = false,
  });

  final _HighlightInfo info;
  final double width;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.tertiary,
        borderRadius: BorderRadius.circular(12),
      ),
      constraints: BoxConstraints(maxWidth: width),
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: isMobile ? 20 : 24,
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Icon(info.icon, size: 36),
          SizedBox(height: isMobile ? 12 : 16),
          SelectableText(
            info.title,

            textAlign: isMobile ? TextAlign.left : TextAlign.center,
          ),
          SizedBox(height: 12),
          SelectableText(
            info.description,

            textAlign: isMobile ? TextAlign.left : TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _HighlightInfo {
  const _HighlightInfo({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

class _ConsultationStrip extends StatelessWidget {
  const _ConsultationStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.tertiary,

        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.symmetric(
        horizontal:
            isMobileView(context)
                ? 20
                : isTabletView(context)
                ? 24
                : 32,
        vertical:
            isMobileView(context)
                ? 20
                : isTabletView(context)
                ? 24
                : 28,
      ),
      padding: EdgeInsets.symmetric(
        horizontal:
            isMobileView(context)
                ? 20
                : isTabletView(context)
                ? 24
                : 32,
        vertical:
            isMobileView(context)
                ? 20
                : isTabletView(context)
                ? 24
                : 28,
      ),

      child: Column(
        crossAxisAlignment:
            isMobileView(context)
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
        children: [
          SelectableText(
            'Need a custom blend?',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
            textAlign:
                isMobileView(context) ? TextAlign.left : TextAlign.center,
          ),
          SizedBox(height: 12),
          SelectableText(
            'Tell us about your timelines, locations, and aspirations. Our consultants will tailor a package and connect you with on-ground partners.',
            textAlign:
                isMobileView(context) ? TextAlign.left : TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
