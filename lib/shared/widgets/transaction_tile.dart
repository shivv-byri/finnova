import 'package:flutter/material.dart';

import 'package:finova/core/theme/finova_semantic_colors.dart';
import 'package:finova/core/utils/constants.dart';
import 'package:finova/shared/widgets/finova_card.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.title,
    required this.category,
    required this.amount,
    required this.type,
    required this.date,
    this.icon,
    this.onTap,
    this.margin,
  });

  factory TransactionTile.fromJson(
    Map<String, dynamic> json, {
    Key? key,
    VoidCallback? onTap,
    EdgeInsetsGeometry? margin,
  }) {
    return TransactionTile(
      key: key,
      title: (json['title'] ?? 'Untitled').toString(),
      category: (json['category'] ?? 'general').toString(),
      amount: (json['amount'] as num?) ?? 0,
      type: (json['type'] ?? 'expense').toString(),
      date: (json['date'] ?? '').toString(),
      onTap: onTap,
      margin: margin,
    );
  }

  final String title;
  final String category;
  final num amount;
  final String type;
  final String date;
  final IconData? icon;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;

  bool get isIncome => type.toLowerCase() == 'income';

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final FinovaSemanticColors semantic =
        theme.extension<FinovaSemanticColors>() ??
        FinovaSemanticColors.fallback(theme.brightness);

    final Color amountColor = isIncome ? semantic.income : semantic.expense;
    final String amountText =
        '${isIncome ? '+' : '-'}\$${amount.toStringAsFixed(2)}';

    return FinovaCard(
      onTap: onTap,
      margin: margin,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: <Widget>[
          _CategoryIcon(
            icon: icon ?? categoryIcon(category),
            backgroundColor: colors.primary.withValues(alpha: 0.12),
            iconColor: colors.primary,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  capitalize(category),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface.withValues(alpha: 0.72),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                amountText,
                textAlign: TextAlign.right,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: amountColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                formatTransactionDate(date),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: iconColor),
    );
  }
}

IconData categoryIcon(String category) {
  switch (category.toLowerCase()) {
    case 'salary':
    case 'freelance':
      return Icons.work_rounded;
    case 'investment':
      return Icons.trending_up_rounded;
    case 'rewards':
      return Icons.card_giftcard_rounded;
    case 'housing':
      return Icons.home_rounded;
    case 'groceries':
      return Icons.local_grocery_store_rounded;
    case 'utilities':
      return Icons.bolt_rounded;
    case 'transport':
      return Icons.directions_car_filled_rounded;
    case 'dining':
      return Icons.restaurant_rounded;
    case 'insurance':
      return Icons.health_and_safety_rounded;
    default:
      return Icons.receipt_long_rounded;
  }
}

String formatTransactionDate(String rawDate) {
  final DateTime? parsed = DateTime.tryParse(rawDate);
  if (parsed == null) {
    return rawDate;
  }

  const List<String> months = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${months[parsed.month - 1]} ${parsed.day}, ${parsed.year}';
}

String capitalize(String value) {
  if (value.isEmpty) {
    return value;
  }

  return '${value[0].toUpperCase()}${value.substring(1)}';
}
