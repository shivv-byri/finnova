import 'package:flutter/material.dart';

import 'package:finova/core/utils/constants.dart';

@immutable
class FinovaSemanticColors extends ThemeExtension<FinovaSemanticColors> {
  const FinovaSemanticColors({
    required this.income,
    required this.expense,
    required this.warning,
  });

  final Color income;
  final Color expense;
  final Color warning;

  @override
  FinovaSemanticColors copyWith({
    Color? income,
    Color? expense,
    Color? warning,
  }) {
    return FinovaSemanticColors(
      income: income ?? this.income,
      expense: expense ?? this.expense,
      warning: warning ?? this.warning,
    );
  }

  @override
  FinovaSemanticColors lerp(
    covariant ThemeExtension<FinovaSemanticColors>? other,
    double t,
  ) {
    if (other is! FinovaSemanticColors) {
      return this;
    }

    return FinovaSemanticColors(
      income: Color.lerp(income, other.income, t) ?? income,
      expense: Color.lerp(expense, other.expense, t) ?? expense,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
    );
  }

  static FinovaSemanticColors fallback(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    return FinovaSemanticColors(
      income: AppColors.profit,
      expense: AppColors.loss,
      warning:
          isDark ? AppColors.warning.withValues(alpha: 0.9) : AppColors.warning,
    );
  }
}
