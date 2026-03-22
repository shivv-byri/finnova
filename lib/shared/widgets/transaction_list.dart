import 'package:flutter/material.dart';

import 'package:finova/core/utils/constants.dart';
import 'package:finova/shared/widgets/transaction_tile.dart';

class TransactionList extends StatelessWidget {
  const TransactionList({
    super.key,
    required this.transactions,
    this.title = 'Recent Transactions',
    this.height = 360,
    this.padding = EdgeInsets.zero,
    this.onTransactionTap,
  });

  final List<Map<String, dynamic>> transactions;
  final String title;
  final double height;
  final EdgeInsetsGeometry padding;
  final ValueChanged<Map<String, dynamic>>? onTransactionTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: height,
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: transactions.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (BuildContext context, int index) {
                final Map<String, dynamic> transaction = transactions[index];
                return TransactionTile.fromJson(
                  transaction,
                  onTap:
                      onTransactionTap == null
                          ? null
                          : () => onTransactionTap!(transaction),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
