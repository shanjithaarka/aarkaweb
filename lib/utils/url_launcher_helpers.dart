// Method to launch phone dialer
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchPhone({String phoneNumber = '+919585806699'}) async {
  try {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(phoneUri);
  } catch (e) {
    debugPrint("Error launching phone dialer: $e");
  }
}

// Method to launch email client
Future<void> launchEmail({String email = 'info@aarka.com'}) async {
  try {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Inquiry from Website',
    );
    await launchUrl(emailUri);
  } catch (e) {
    debugPrint("Error launching email: $e");
  }
}

Future<void> launchWebUrl(String url) async {
  try {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      debugPrint("Could not launch $url");
    }
  } catch (e) {
    debugPrint("Error launching URL: $e");
  }
}
