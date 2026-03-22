import 'package:flutter/material.dart';

import 'package:finova/core/utils/constants.dart';
import 'package:finova/shared/widgets/finova_card.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  static const List<_GoalData> _mockGoals = <_GoalData>[
    _GoalData(title: 'Emergency Fund', targetAmount: 12000, savedAmount: 7600),
    _GoalData(title: 'Vacation', targetAmount: 4500, savedAmount: 1800),
    _GoalData(title: 'New Laptop', targetAmount: 2200, savedAmount: 1320),
    _GoalData(
      title: 'Home Down Payment',
      targetAmount: 30000,
      savedAmount: 9450,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Goals')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        children: <Widget>[
          Text(
            'Goals',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Track your financial targets',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurface.withValues(alpha: 0.72),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          ..._mockGoals.map(
            (_GoalData goal) => _GoalCard(
              goal: goal,
              margin: const EdgeInsets.only(bottom: AppSpacing.lg),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Add Goal coming soon')));
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Goal'),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.goal, this.margin});

  final _GoalData goal;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final double progress = goal.progress.clamp(0, 1);
    final String progressPercentage = '${(progress * 100).round()}%';

    return FinovaCard(
      margin: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  goal.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  progressPercentage,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: _AmountInfo(
                  label: 'Target',
                  value: _formatCurrency(goal.targetAmount),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: _AmountInfo(
                  label: 'Saved',
                  value: _formatCurrency(goal.savedAmount),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.button),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: progress,
              backgroundColor: colors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountInfo extends StatelessWidget {
  const _AmountInfo({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurface.withValues(alpha: 0.66),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _GoalData {
  const _GoalData({
    required this.title,
    required this.targetAmount,
    required this.savedAmount,
  });

  final String title;
  final double targetAmount;
  final double savedAmount;

  double get progress {
    if (targetAmount <= 0) {
      return 0;
    }

    return savedAmount / targetAmount;
  }
}

String _formatCurrency(double amount) {
  final String fixed = amount.toStringAsFixed(0);
  final RegExp pattern = RegExp(r'\B(?=(\d{3})+(?!\d))');
  final String withCommas = fixed.replaceAllMapped(pattern, (Match m) => ',');
  return '\$$withCommas';
}
