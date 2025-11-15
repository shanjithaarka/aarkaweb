import 'package:flutter/material.dart';

class HoverAnimatedContainer extends StatefulWidget {
  const HoverAnimatedContainer({
    super.key,
    required this.child,
    this.heightFlex = 100,
  });
  final double heightFlex;
  final Widget child;

  @override
  State<HoverAnimatedContainer> createState() => _HoverAnimatedContainerState();
}

class _HoverAnimatedContainerState extends State<HoverAnimatedContainer> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final contentHeight =
        MediaQuery.of(context).size.height * widget.heightFlex / 100;
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isHovered = true),
        onTapUp: (_) => setState(() => isHovered = false),
        child: Container(
          height: contentHeight,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 1.0, end: isHovered ? 1.75 : 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            builder: (context, value, child) {
              return Transform(
                origin: Offset(100, contentHeight / 2),
                transform:
                    Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..scale(value),
                child: child,
              );
            },
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
