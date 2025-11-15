import 'package:flutter/material.dart';

class GlassContainer extends StatelessWidget {
  final double width;
  final double height;
  final Widget? child;
  final double borderRadius;

  const GlassContainer({
    super.key,
    this.width = 200,
    this.height = 200,
    this.child,
    this.borderRadius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.inverseSurface.withAlpha(
            200,
          ), // semi-transparent background
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.inverseSurface.withAlpha(75), // subtle border
            width: 1.5,
          ),
        ),
        child: child != null ? Center(child: child) : null,
      ),

      // BackdropFilter(
      //   filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
      //   child: ,
      // ),
    );
  }
}
