import 'package:flutter/material.dart';

import 'package:finova/core/utils/constants.dart';
import 'package:finova/features/ai_chat/view/ai_chat_screen.dart';
import 'package:finova/features/dashboard/view/dashboard_screen.dart';
import 'package:finova/features/expenses/view/expenses_screen.dart';
import 'package:finova/features/goals/view/goals_screen.dart';
import 'package:finova/features/profile/view/profile_screen.dart';

enum AppTab { dashboard, expenses, aiChat, goals, profile }

class FinovaNavigationShell extends StatefulWidget {
  const FinovaNavigationShell({super.key});

  @override
  State<FinovaNavigationShell> createState() => _FinovaNavigationShellState();
}

class _FinovaNavigationShellState extends State<FinovaNavigationShell> {
  int _selectedIndex = AppTab.dashboard.index;

  late final List<Widget> _screens = <Widget>[
    const DashboardScreen(),
    const ExpensesScreen(),
    const AIChatScreen(),
    const GoalsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: colors.shadow.withValues(alpha: 0.12),
              blurRadius: 22,
              offset: const Offset(0, -6),
              spreadRadius: -12,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              if (_selectedIndex == index) {
                return;
              }
              setState(() => _selectedIndex = index);
            },
            elevation: 1,
            backgroundColor: colors.surface,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: <NavigationDestination>[
              NavigationDestination(
                icon: Icon(Icons.grid_view_rounded),
                selectedIcon: Icon(Icons.grid_view),
                label: AppConstants.bottomNavLabels[0],
              ),
              NavigationDestination(
                icon: Icon(Icons.receipt_long_rounded),
                selectedIcon: Icon(Icons.receipt_long),
                label: AppConstants.bottomNavLabels[1],
              ),
              NavigationDestination(
                icon: Icon(Icons.auto_awesome_rounded),
                selectedIcon: Icon(Icons.auto_awesome),
                label: AppConstants.bottomNavLabels[2],
              ),
              NavigationDestination(
                icon: Icon(Icons.flag_rounded),
                selectedIcon: Icon(Icons.flag),
                label: AppConstants.bottomNavLabels[3],
              ),
              NavigationDestination(
                icon: Icon(Icons.person_rounded),
                selectedIcon: Icon(Icons.person),
                label: AppConstants.bottomNavLabels[4],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FinovaBottomNav extends StatelessWidget {
  const FinovaBottomNav({
    super.key,
    required this.currentTab,
    required this.onTabSelected,
  });

  final AppTab currentTab;
  final ValueChanged<AppTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentTab.index,
      onDestinationSelected: (int index) => onTabSelected(AppTab.values[index]),
      destinations: <NavigationDestination>[
        NavigationDestination(
          icon: Icon(Icons.grid_view_rounded),
          selectedIcon: Icon(Icons.grid_view),
          label: AppConstants.bottomNavLabels[0],
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_rounded),
          selectedIcon: Icon(Icons.receipt_long),
          label: AppConstants.bottomNavLabels[1],
        ),
        NavigationDestination(
          icon: Icon(Icons.auto_awesome_rounded),
          selectedIcon: Icon(Icons.auto_awesome),
          label: AppConstants.bottomNavLabels[2],
        ),
        NavigationDestination(
          icon: Icon(Icons.flag_rounded),
          selectedIcon: Icon(Icons.flag),
          label: AppConstants.bottomNavLabels[3],
        ),
        NavigationDestination(
          icon: Icon(Icons.person_rounded),
          selectedIcon: Icon(Icons.person),
          label: AppConstants.bottomNavLabels[4],
        ),
      ],
    );
  }
}
