import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

extension AppSizes on BuildContext {
  double get bottomSafeArea => MediaQuery.viewPaddingOf(this).bottom;

  /// Exact bottom clearance for scrollable tab bodies under `Scaffold(extendBody: true)`:
  /// `MediaQuery.paddingOf(this).bottom` holds the measured floating nav bar height
  /// (including system bottom inset), plus `24.dp` breathing room above it.
  double get bottomNavClearance => MediaQuery.paddingOf(this).bottom + 24.dp;
}
