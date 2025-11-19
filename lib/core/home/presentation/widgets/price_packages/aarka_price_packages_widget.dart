import 'package:aarkaweb/core/home/data/price_packages_data.dart';
import 'package:aarkaweb/core/home/domain/entities/price_package_entity.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

class AarkaPricePackagesWidget extends StatefulWidget {
  const AarkaPricePackagesWidget({super.key});

  @override
  State<AarkaPricePackagesWidget> createState() =>
      _AarkaPricePackagesWidgetState();
}

class _AarkaPricePackagesWidgetState extends State<AarkaPricePackagesWidget> {
  late final Map<String, bool> expansionState;
  late final List<PricePackage> packages;

  @override
  void initState() {
    super.initState();
    packages = PricePackageData.getAllPackages();

    // Initialize all feature categories collapsed
    expansionState = {};
    for (var category in _getAllFeatureCategories()) {
      expansionState[category] = false;
    }
  }

  List<String> _getAllFeatureCategories() {
    return [
      Feature.design,
      Feature.projectManagement,
      Feature.structure,
      Feature.bathRoomAndPlumbing,
      Feature.flooring,
      Feature.kitchenAndDining,
      Feature.doorWindowsAndRailing,
      Feature.painting,
      Feature.electrical,
      Feature.whatsNotIncluded,
    ];
  }

  String _getDisplayName(String featureKey) {
    switch (featureKey) {
      case 'Design':
        return 'Design Features';
      case 'Project Management':
        return 'Project Management';
      case 'Structure':
        return 'Structure Features';
      case 'Bathroom & Plumbing':
        return 'Bathroom & Plumbing';
      case 'Flooring':
        return 'Flooring Options';
      case 'Kitchen & Dining':
        return 'Kitchen & Dining';
      case 'Door, Windows & Railing':
        return 'Doors, Windows & Railing';
      case 'Painting':
        return 'Painting Features';
      case 'Electrical':
        return 'Electrical Features';
      case 'What\'s Not Included':
        return 'What\'s Not Included';
      default:
        return featureKey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final horizontalMargin = getWidth(
      context,
      percent: isMobileView(context) ? 2.5 : 10,
    );
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
      child:
          (isMobileView(context) || isTabletView(context))
              ? buildListWidget()
              : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: horizontalMargin * 0.25,
                children:
                    packages.map((pkg) {
                      return Expanded(flex: 1, child: buildPackageCard(pkg));
                    }).toList(),
              ),
    );
  }

  Widget buildListWidget() {
    return ListView(
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      children:
          packages.map((pkg) {
            return buildPackageCard(pkg);
          }).toList(),
    );
  }

  Widget buildPackageCard(PricePackage pkg) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Theme.of(context).colorScheme.surfaceContainer,
            Theme.of(context).colorScheme.surfaceContainerHigh,
            Theme.of(context).colorScheme.surfaceContainerHighest,
            Theme.of(context).colorScheme.surfaceContainerHighest,
          ],
        ),
        // color: Theme.of(context).colorScheme.surfaceContainerHighest,
        boxShadow: [
          BoxShadow(spreadRadius: 0, blurRadius: 12, offset: Offset(0, 6)),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Package header
          Container(
            height: 120,
            decoration: BoxDecoration(),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SelectableText(
                    pkg.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      // color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  SelectableText(
                    "₹${pkg.price} per sqft",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          ...pkg.featureSet.features.entries.map((featureEntry) {
            String categoryKey = featureEntry.key;
            List<FeatureItem> features = featureEntry.value;
            final bool isExpanded = expansionState[categoryKey]!;

            return ExpansionTile(
              key: ValueKey(
                "${pkg.title}-$categoryKey-${expansionState[categoryKey]}",
              ),
              title: Text(
                _getDisplayName(categoryKey),
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              initiallyExpanded: isExpanded,
              onExpansionChanged: (expanded) {
                setState(() {
                  // Only expand one category at a time for mobile
                  if (isMobileView(context)) {
                    for (var cat in _getAllFeatureCategories()) {
                      if (cat == categoryKey) {
                        expansionState[cat] = expanded;
                      } else {
                        expansionState[cat] = false;
                      }
                    }
                  } else {
                    expansionState[categoryKey] = expanded;
                  }
                });
              },
              children: [
                AarkaPackageFeatureCard(
                  features: features,
                  isExpanded: isExpanded,
                ),
              ],
            );
          }),

          SizedBox(height: 20),
          Row(
            children: [
              Expanded(flex: 1, child: Container()),
              Expanded(
                flex: 4,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    "Select Package",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              ),
              Expanded(flex: 1, child: Container()),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class AarkaPackageFeatureCard extends StatelessWidget {
  const AarkaPackageFeatureCard({
    super.key,
    required this.features,
    required this.isExpanded,
  });

  final List<FeatureItem> features;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        boxShadow: [
          BoxShadow(spreadRadius: 0, blurRadius: 12, offset: Offset(0, 6)),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:
            features.map((feature) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: SelectableText(
                  feature.header != null
                      ? "• ${feature.header} ${feature.description}"
                      : "• ${feature.description}",
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    // color: textColor,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
