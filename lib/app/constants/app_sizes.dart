import 'package:flutter/material.dart';

extension AppSizes on BuildContext {
  double get bottomSafeArea => MediaQuery.viewPaddingOf(this).bottom;
}
