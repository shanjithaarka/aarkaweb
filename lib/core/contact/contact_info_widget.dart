import 'package:aarkaweb/core/commons/footer/link_widget.dart';
import 'package:aarkaweb/resources/app_theme.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:aarkaweb/utils/url_launcher_helpers.dart';
import 'package:flutter/material.dart';

class ContactInfoWidget extends StatelessWidget {
  const ContactInfoWidget({super.key, this.isMobile = false});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final height = getHeight(context, percent: isMobile ? 40 : 20);
    final iconSize = isMobile ? 32.0 : 48.0;
    final textStyle = TextStyle(
      color:
          AppTheme.isDarkMode(context)
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.primary,
      fontSize: isMobile ? 14 : 16,
    );
    final iconColor =
        AppTheme.isDarkMode(context)
            ? Theme.of(context).colorScheme.onSurface
            : Theme.of(context).colorScheme.primary;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : height * 0.25,
        // vertical: isMobile ? 8 : 16,
      ),
      height: height,
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        children: [
          Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: height * (isMobile ? 0.1 : 0.2),
                vertical: height * (isMobile ? 0.05 : 0.1),
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone, color: iconColor, size: iconSize),
                    SizedBox(height: 8),
                    LinkWidget(onTap: launchPhone, text: "91 9585806699"),

                    SizedBox(height: 4),
                    SelectableText(
                      "Business Hours: 9 AM - 6 PM",
                      style: textStyle.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: height * (isMobile ? 0.1 : 0.2),
                vertical: height * (isMobile ? 0.05 : 0.1),
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mail_outline, color: iconColor, size: iconSize),
                    SizedBox(height: 8),
                    LinkWidget(
                      onTap: launchEmail,
                      text: "main@aarkaprojects.com",
                    ),
                    SizedBox(height: 4),
                    SelectableText(
                      "Reach us anytime for support",
                      style: textStyle.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
