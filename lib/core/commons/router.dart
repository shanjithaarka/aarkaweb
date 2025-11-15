import 'package:aarkaweb/core/about/about_page.dart';
import 'package:aarkaweb/core/contact/contact_page.dart';
import 'package:aarkaweb/core/home/presentation/home_page.dart';
import 'package:aarkaweb/core/packages_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
    GoRoute(path: '/contact', builder: (context, state) => const ContactPage()),
    GoRoute(
      path: '/packages',
      builder: (context, state) => const PackagesPage(),
    ),
  ],
);
