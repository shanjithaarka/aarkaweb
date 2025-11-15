import 'package:flutter/widgets.dart';

double getWidth(BuildContext context, {double percent = 100}) =>
    MediaQuery.of(context).size.width * percent / 100;
double getHeight(BuildContext context, {double percent = 100}) =>
    MediaQuery.of(context).size.height * percent / 100;

bool isMobileView(BuildContext context) =>
    getWidth(context) < 600 ? true : false;

bool isTabletView(BuildContext context) =>
    getWidth(context) > 600 && getWidth(context) < 1020 ? true : false;

bool isDesktopView(BuildContext context) =>
    getWidth(context) > 1020 ? true : false;
