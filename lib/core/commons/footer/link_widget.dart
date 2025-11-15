import 'package:aarkaweb/resources/app_theme.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

class LinkWidget extends StatelessWidget {
  const LinkWidget({super.key, required this.onTap, required this.text});

  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: LinkText(text: text));
  }
}

class LinkText extends StatefulWidget {
  const LinkText({super.key, required this.text});
  final String text;

  @override
  State<LinkText> createState() => _LinkTextState();
}

class _LinkTextState extends State<LinkText> {
  Color urlColor = Colors.transparent;
  Color normalColor = Colors.transparent;
  Color hoverColor = Colors.transparent;
  bool isHovered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    normalColor =
        AppTheme.isDarkMode(context)
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).primaryColor;
    hoverColor = Theme.of(context).colorScheme.tertiary;
    if (!isHovered) {
      urlColor = normalColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    TextStyle? textStyle = Theme.of(context).textTheme.labelMedium;

    return MouseRegion(
      onEnter:
          (event) => setState(() {
            urlColor = hoverColor;
            isHovered = true;
          }),
      onExit:
          (event) => setState(() {
            urlColor = normalColor;
            isHovered = false;
          }),

      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          boxShadow: [
            if (isHovered)
              BoxShadow(
                color: urlColor.withAlpha(isHovered ? 50 : 0),
                blurRadius: 4,
                spreadRadius: 1,
              ),
          ],
          // color: isHovered ? normalColor.withAlpha(50) : Colors.transparent,
        ),

        child: Text(
          widget.text,
          style: textStyle?.copyWith(
            color: urlColor,
            fontSize: textStyle.fontSize! * (isHovered ? 1.15 : 1),
          ),
        ),
      ),
    );
  }
}
