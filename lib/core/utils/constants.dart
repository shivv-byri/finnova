import 'package:flutter/material.dart';

class AppConstants {
  const AppConstants._();

  static const String appNamePrefix = 'FIN';
  static const String appNameSuffix = 'OVA';

  static const List<String> bottomNavLabels = <String>[
    'Dashboard',
    'Expenses',
    'AI Chat',
    'Goals',
    'Profile',
  ];

  static const Duration networkTimeout = Duration(seconds: 20);
}

class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFF2D7DD2);

  static const Color darkBackground = Color(0xFF0E1119);
  static const Color darkSurface = Color(0xFF1A1F2E);

  static const Color lightBackground = Color(0xFFF0F2F7);
  static const Color lightSurface = Color(0xFFFFFFFF);

  static const Color textDark = Color(0xFFFFFFFF);
  static const Color textLight = Color(0xFF000000);

  static const Color profit = Color(0xFF22C55E);
  static const Color loss = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  static const Color brandDark = Color(0xFF111827);
}

class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
}

class AppRadius {
  const AppRadius._();

  static const double card = 18;
  static const double button = 16;
}
