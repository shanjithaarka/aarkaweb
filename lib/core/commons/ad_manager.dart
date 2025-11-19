import 'dart:async';

import 'package:aarkaweb/core/commons/adv_popup_widget.dart';
import 'package:aarkaweb/services/api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@singleton
@injectable
class AdManager {
  Timer? timer;
  final int adIntervalSeconds = 30;
  BuildContext? context;
  bool isAdDisplayed = false;
  final ApiService apiService;
  DateTime? lastAdShownTime;

  AdManager(this.apiService) {
    if (kDebugMode) {
      print('AdManager instance created');
    }
    _initializeAdTimer();
  }

  void setContext(BuildContext ctx) {
    if (kDebugMode) {
      print(
        'Setting context - previous context: ${context != null}, new context mounted: ${ctx.mounted}',
      );
    }
    context = ctx;
  }

  void adDismissed() {
    if (kDebugMode) {
      print('Ad dismissed, resetting flag');
    }
    isAdDisplayed = false;
  }

  void _initializeAdTimer() {
    // Cancel existing timer if any
    timer?.cancel();

    timer = Timer.periodic(Duration(seconds: adIntervalSeconds), (Timer t) {
      if (kDebugMode) {
        print(
          'Timer tick - isAdDisplayed: $isAdDisplayed, context mounted: ${context?.mounted}',
        );
      }
      if (!isAdDisplayed && context != null && context!.mounted) {
        _showAd();
      }
    });
  }

  void _showAd() {
    // Double-check to prevent race conditions
    if (isAdDisplayed) {
      if (kDebugMode) {
        print('Ad already displayed, skipping');
      }
      return;
    }
    if (context == null || !context!.mounted) return;

    // Additional check: ensure at least adIntervalSeconds have passed since last ad
    if (lastAdShownTime != null) {
      final secondsSinceLastAd =
          DateTime.now().difference(lastAdShownTime!).inSeconds;
      if (secondsSinceLastAd < adIntervalSeconds) {
        if (kDebugMode) {
          print(
            'Too soon! Only $secondsSinceLastAd seconds since last ad. Need $adIntervalSeconds seconds.',
          );
        }
        return;
      }
    }

    if (kDebugMode) {
      print('Showing ad dialog at ${DateTime.now()}');
    }
    isAdDisplayed = true;
    lastAdShownTime = DateTime.now();

    showDialog(
      barrierDismissible: false,
      context: context!,
      builder: (BuildContext context) {
        return PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) {
              adDismissed();
            }
          },
          child: AlertDialog(
            // title: const Text('Advertisement'),
            content: AdvPopup(),
          ),
        );
      },
    ).then((_) {
      // Ensure flag is reset even if dialog is dismissed unexpectedly
      adDismissed();
    });
  }

  void dispose() {
    if (kDebugMode) {
      print('AdManager disposing');
    }
    timer?.cancel();
    timer = null;
  }
}
