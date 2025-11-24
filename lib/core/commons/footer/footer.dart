import 'package:aarkaweb/core/commons/footer/link_widget.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:aarkaweb/utils/url_launcher_helpers.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class Footer extends StatefulWidget {
  const Footer({super.key});

  @override
  State<Footer> createState() => _FooterState();
}

class _FooterState extends State<Footer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.surfaceContainerLow.withAlpha(200),
            Theme.of(context).colorScheme.surfaceContainer.withAlpha(220),
            Theme.of(context).colorScheme.surfaceContainerHigh,
            Theme.of(context).colorScheme.surfaceContainerHighest,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.surface,
            blurRadius: 8,
            spreadRadius: 4,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            color: Theme.of(context).colorScheme.primary,
            child: Column(
              children: [
                SelectableText(
                  "Call us Today",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                SelectableText(
                  "+91 95 858 06699",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          if (!isMobileView(context) || !isTabletView(context)) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 50.0,
                vertical: 40.0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // About Company
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SelectableText(
                          "ABOUT COMPANY",
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SelectableText(
                          "AARKA",
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 8,
                          ),
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              5,
                              (index) => Icon(
                                Icons.star,
                                size: 20,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SelectableText(
                          "Rated 5/5 based on average customer ratings",
                        ),
                        const SizedBox(height: 15),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _socialIcon(FontAwesomeIcons.facebookF),
                              const SizedBox(width: 15),
                              _socialIcon(
                                FontAwesomeIcons.instagram,
                                onTap:
                                    () => launchWebUrl(
                                      "https://www.instagram.com/aarkaprojects/",
                                    ),
                              ),
                              const SizedBox(width: 15),
                              _socialIcon(FontAwesomeIcons.youtube),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Quick Links
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SelectableText("QUICK LINKS"),
                        const SizedBox(height: 20),
                        _quickLink("Home", "home"),
                        _quickLink("About Us", "aboutUs"),
                        _quickLink("Projects", "projects"),
                        // _quickLink("Design Package", brandColor),
                        _quickLink("Packages", "packages"),
                        _quickLink("Contact Us", "contactUs"),
                        _quickLink("Customer Login", "customerLogin"),
                      ],
                    ),
                  ),

                  // Office Address
                  if (!isMobileView(context) && !isTabletView(context))
                    Expanded(child: OfficeAddressWidget()),
                ],
              ),
            ),
            const Divider(color: Colors.white24, height: 1),
          ],

          if (isMobileView(context) || isTabletView(context))
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [OfficeAddressWidget()],
            ),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: SelectableText(
              "Copyright © 2025 AARKA. All rights reserved.",

              textAlign: TextAlign.center,
            ),
          ),

          SelectableText(
            "Powered by AGENTIQ MINDS LLP",
            style: Theme.of(context).textTheme.labelSmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon, {VoidCallback? onTap}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.tertiary),
      ),
      child: LinkIcon(icon: icon, onTap: onTap),
      // child: FaIcon(
      //   icon,
      //   color: Theme.of(context).colorScheme.secondary,
      //   size: 16,
      // ),
    );
  }

  Widget _quickLink(String text, String linkName) {
    VoidCallback onTap = () {};
    switch (linkName) {
      case "home":
        onTap = () => context.go('/');
        break;
      case "aboutUs":
        onTap = () => context.go('/about');
        break;
      case "projects":
        break;
      case "packages":
        onTap = () => context.go('/packages');
        break;
      case "contactUs":
        onTap = () => context.go('/contact');
        break;
      case "customerLogin":
        break;
      default:
        break;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Icon(Icons.play_arrow, size: 12),
            const SizedBox(width: 8),
            LinkWidget(text: text, onTap: onTap),
          ],
        ),
      ),
    );
  }
}

class OfficeAddressWidget extends StatelessWidget {
  const OfficeAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectableText("OFFICE ADDRESS"),
        const SizedBox(height: 20),
        Row(
          children: [
            Icon(Icons.location_on, size: 16),
            const SizedBox(width: 10),
            Text(
              "No.367/06, Mullamparappu, Erode,\n Tamil Nadu 638002",

              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        const SizedBox(height: 20),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Icon(Icons.phone, size: 16),
              const SizedBox(width: 10),
              LinkWidget(onTap: launchPhone, text: "91 9585806699"),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Icon(Icons.email, size: 16),
              const SizedBox(width: 10),
              LinkWidget(onTap: launchEmail, text: "support@aarka.com"),
            ],
          ),
        ),
      ],
    );
  }
}
