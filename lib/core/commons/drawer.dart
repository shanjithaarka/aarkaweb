import 'package:aarkaweb/core/commons/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Drawer endDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      children: [
        DrawerHeader(child: SelectableText("AARKA PROJECTS")),
        MenuItem("Home", () {
          context.go('/');
        }),
        MenuItem("About Us", () {
          context.go('/about');
        }),
        // MenuItem("Projects", () {}),
        MenuItem("Packages", () {
          context.go('/packages');
        }),

        MenuItem("Contact", () {
          context.go('/contact');
        }),
      ],
    ),
  );
}
