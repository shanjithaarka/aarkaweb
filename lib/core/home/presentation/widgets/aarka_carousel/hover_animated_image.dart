import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HoverAnimatedImage extends StatefulWidget {
  const HoverAnimatedImage({super.key, required this.height});
  final double height;

  @override
  State<HoverAnimatedImage> createState() => _HoverAnimatedImageState();
}

class _HoverAnimatedImageState extends State<HoverAnimatedImage> {
  bool isHovered = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: MouseRegion(
        onEnter: (_) => setState(() => isHovered = false),
        onExit: (_) => setState(() => isHovered = true),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Base cylinder stays fixed
            SvgPicture.asset(
              "assets/images/tech_experts.svg",
              colorFilter: const ColorFilter.mode(
                Color.fromARGB(255, 37, 26, 0),
                BlendMode.srcIn,
              ),
              fit: BoxFit.cover,
            ),

            TweenAnimationBuilder<double>(
              tween: Tween<double>(
                begin: 1.0,
                end: isHovered ? 1.0 : 0, // shrink pillars on hover
              ),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              builder: (context, value, child) {
                return Transform(
                  alignment: Alignment.bottomCenter,
                  transform:
                      Matrix4.identity()
                        ..setEntry(3, 2, 0.001) // perspective
                        ..scale(1.0, value), // only scale Y
                  child: child,
                );
              },
              child: SvgPicture.asset(
                "assets/images/tech_experts2.svg",
                fit: BoxFit.cover,
                colorFilter: const ColorFilter.mode(
                  Color.fromARGB(255, 255, 175, 1),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
