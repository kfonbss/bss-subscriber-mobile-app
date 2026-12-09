import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The app's one money format: ₹, Indian grouping, always two decimals, no
/// space, e.g. ₹708.00 and ₹1,599.00. Use [RupeeExtension.rupees].
final NumberFormat rupeeFormat = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 2,
);

extension RupeeExtension on num {
  /// e.g. 708 → ₹708.00, 1599.5 → ₹1,599.50.
  String get rupees => rupeeFormat.format(this);
}

extension ExtString on String {
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  String get toCapitalized {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Deprecated alias kept for backward-compatibility — use [toCapitalized].
  @Deprecated('Use toCapitalized instead')
  String get toCaptialized => toCapitalized;
}


extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // Define your breakpoints here
  bool get isTablet => screenWidth >= 600;
  bool get isMobile => screenWidth < 600;
  bool get isDesktop => screenWidth >= 1200;
}
