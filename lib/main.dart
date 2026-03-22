import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:finova/core/theme/app_theme.dart';
import 'package:finova/shared/widgets/bottom_nav.dart';

void main() {
  runApp(const ProviderScope(child: FinovaApp()));
}

class FinovaApp extends StatelessWidget {
  const FinovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FINOVA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const FinovaNavigationShell(),
    );
  }
}
