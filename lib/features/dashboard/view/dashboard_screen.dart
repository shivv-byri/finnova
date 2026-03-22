import 'package:flutter/material.dart';

import 'package:finova/core/services/mock_data_service.dart';
import 'package:finova/core/utils/constants.dart';
import 'package:finova/features/dashboard/view/widgets/spending_chart.dart';
import 'package:finova/shared/widgets/finova_card.dart';
import 'package:finova/shared/widgets/transaction_list.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isContentVisible = false;
  final MockDataService _mockDataService = const MockDataService();
  late final Future<List<Map<String, dynamic>>> _transactionsFuture;

  @override
  void initState() {
    super.initState();
    _transactionsFuture = _loadTransactions();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      setState(() => _isContentVisible = true);
    });
  }

  Future<List<Map<String, dynamic>>> _loadTransactions() async {
    final Map<String, dynamic> mockData = await _mockDataService.loadMockData();
    final dynamic dashboardData = mockData['data'];

    if (dashboardData is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid mock data: expected "data" object in payload.',
      );
    }

    final dynamic rawTransactions = dashboardData['transactions'];
    if (rawTransactions is! List) {
      throw const FormatException(
        'Invalid mock data: expected "transactions" list in payload.',
      );
    }

    return rawTransactions
        .map<Map<String, dynamic>>((dynamic item) {
          if (item is! Map) {
            throw const FormatException(
              'Invalid mock data: each transaction item must be an object.',
            );
          }

          return item.map(
            (dynamic key, dynamic value) => MapEntry(key.toString(), value),
          );
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: _EntranceMotion(
          isVisible: _isContentVisible,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _FinovaBrandHeader(
                  subtitle: 'Welcome back',
                  finColor: colors.onSurface,
                  ovaColor: colors.primary,
                ),
                const SizedBox(height: AppSpacing.xl),
                FinovaCard(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: _BalanceCard(
                    amount: '\$24,590.20',
                    monthlyChange: 2.4,
                    isPositive: true,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: FinovaCard(
                        child: _StatTile(
                          title: 'Income',
                          amount: '\$8,120',
                          color: AppColors.profit,
                          icon: Icons.south_west_rounded,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: FinovaCard(
                        child: _StatTile(
                          title: 'Expense',
                          amount: '\$5,430',
                          color: colors.error,
                          icon: Icons.north_east_rounded,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                FinovaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Spending Overview',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const SizedBox(height: 220, child: SpendingChart()),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FinovaCard(
                  child: _AIInsightCard(
                    text:
                        'Your largest category is Food & Dining. You can save up to \$320 by reducing weekend delivery spends.',
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FutureBuilder<List<Map<String, dynamic>>>(
                  future: _transactionsFuture,
                  builder: (
                    BuildContext context,
                    AsyncSnapshot<List<Map<String, dynamic>>> snapshot,
                  ) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const _TransactionsLoadingState();
                    }

                    if (snapshot.hasError) {
                      return _TransactionsErrorState(
                        message: 'Unable to load recent transactions.',
                      );
                    }

                    final List<Map<String, dynamic>> transactions =
                        snapshot.data ?? <Map<String, dynamic>>[];

                    if (transactions.isEmpty) {
                      return const _TransactionsEmptyState();
                    }

                    return TransactionList(
                      transactions: transactions,
                      title: 'Recent Transactions',
                      height: 340,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EntranceMotion extends StatelessWidget {
  const _EntranceMotion({required this.isVisible, required this.child});

  final bool isVisible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOut,
      opacity: isVisible ? 1 : 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeOutCubic,
        offset: isVisible ? Offset.zero : const Offset(0, 0.03),
        child: child,
      ),
    );
  }
}

class _FinovaBrandHeader extends StatelessWidget {
  const _FinovaBrandHeader({
    required this.subtitle,
    required this.finColor,
    required this.ovaColor,
  });

  final String subtitle;
  final Color finColor;
  final Color ovaColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        RichText(
          text: TextSpan(
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
            ),
            children: <InlineSpan>[
              TextSpan(
                text: AppConstants.appNamePrefix,
                style: TextStyle(color: finColor),
              ),
              const WidgetSpan(child: SizedBox(width: 2)),
              TextSpan(
                text: AppConstants.appNameSuffix,
                style: TextStyle(color: ovaColor),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({
    required this.amount,
    required this.monthlyChange,
    required this.isPositive,
  });

  final String amount;
  final double monthlyChange;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final Color trendColor = isPositive ? AppColors.profit : colors.error;
    final IconData trendIcon =
        isPositive ? Icons.trending_up_rounded : Icons.trending_down_rounded;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.card - 2),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            colors.primary.withValues(alpha: 0.13),
            colors.surface,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Total Balance',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurface.withValues(alpha: 0.76),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 520),
              curve: Curves.easeOutCubic,
              tween: Tween<double>(begin: 0, end: 1),
              builder: (BuildContext context, double value, Widget? child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: 0.96 + (value * 0.04),
                    alignment: Alignment.centerLeft,
                    child: child,
                  ),
                );
              },
              child: Text(
                amount,
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.05,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: trendColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(trendIcon, size: 18, color: trendColor),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '${isPositive ? '+' : '-'}${monthlyChange.toStringAsFixed(1)}% this month',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: trendColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Compared with last month',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurface.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
  });

  final String title;
  final String amount;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 16, color: color),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          amount,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          width: 30,
          height: 4,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
      ],
    );
  }
}

class _AIInsightCard extends StatelessWidget {
  const _AIInsightCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.lightbulb_rounded,
                color: colors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'AI Insight',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.primary.withValues(alpha: 0.18)),
          ),
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurface.withValues(alpha: 0.86),
              height: 1.42,
            ),
          ),
        ),
      ],
    );
  }
}

class _TransactionsLoadingState extends StatelessWidget {
  const _TransactionsLoadingState();

  @override
  Widget build(BuildContext context) {
    return const FinovaCard(
      child: SizedBox(
        height: 180,
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _TransactionsErrorState extends StatelessWidget {
  const _TransactionsErrorState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return FinovaCard(
      child: SizedBox(
        height: 180,
        child: Center(
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurface.withValues(alpha: 0.75),
            ),
          ),
        ),
      ),
    );
  }
}

class _TransactionsEmptyState extends StatelessWidget {
  const _TransactionsEmptyState();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return FinovaCard(
      child: SizedBox(
        height: 180,
        child: Center(
          child: Text(
            'No transactions available yet.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurface.withValues(alpha: 0.72),
            ),
          ),
        ),
      ),
    );
  }
}
