import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/const/routes.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';

class AppNavigationBar extends StatelessWidget {
  final int selectedIndex;

  const AppNavigationBar({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final labelGrowth = MediaQuery.textScalerOf(context).scale(12) - 12;
    return NavigationBar(
      height: 72 + labelGrowth * 6,
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      selectedIndex: selectedIndex,
      onDestinationSelected:
          (index) => _selectDestination(context, selectedIndex, index),
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.calculate_outlined),
          selectedIcon: const Icon(Icons.calculate),
          label: t.a11yEvaluate,
        ),
        NavigationDestination(
          icon: const Icon(Icons.auto_stories_outlined),
          selectedIcon: const Icon(Icons.auto_stories),
          label: t.expressionLibrary,
        ),
        NavigationDestination(
          icon: const Icon(Icons.school_outlined),
          selectedIcon: const Icon(Icons.school),
          label: t.practiceMode,
        ),
        NavigationDestination(
          icon: const Icon(Icons.more_horiz),
          label: t.more_info,
        ),
      ],
    );
  }
}

class AppNavigationRail extends StatelessWidget {
  final int selectedIndex;

  const AppNavigationRail({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return NavigationRail(
      selectedIndex: selectedIndex,
      labelType: NavigationRailLabelType.all,
      onDestinationSelected:
          (index) => _selectDestination(context, selectedIndex, index),
      destinations: [
        NavigationRailDestination(
          icon: const Icon(Icons.calculate_outlined),
          selectedIcon: const Icon(Icons.calculate),
          label: Text(t.a11yEvaluate),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.auto_stories_outlined),
          selectedIcon: const Icon(Icons.auto_stories),
          label: Text(t.expressionLibrary),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.school_outlined),
          selectedIcon: const Icon(Icons.school),
          label: Text(t.practiceMode),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.more_horiz),
          label: Text(t.more_info),
        ),
      ],
    );
  }
}

bool useNavigationRail(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= 720;

void _selectDestination(BuildContext context, int current, int index) {
  if (index == current) return;
  switch (index) {
    case 0:
      Navigator.pushReplacementNamed(context, Routes.calculator);
    case 1:
      Navigator.pushReplacementNamed(context, Routes.library);
    case 2:
      Navigator.pushReplacementNamed(context, Routes.practice);
    case 3:
      showAppMoreSheet(context);
  }
}

Future<void> showAppMoreSheet(BuildContext context) {
  final t = AppLocalizations.of(context)!;
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder:
        (sheetContext) => ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
          children: [
            ListTile(
              leading: const Icon(Icons.compare_arrows_rounded),
              title: Text(t.equivalenceChecker),
              onTap: () => _open(sheetContext, context, Routes.equivalence),
            ),
            ListTile(
              leading: const Icon(Icons.grid_on_rounded),
              title: Text(t.tableToExpression),
              onTap:
                  () => _open(sheetContext, context, Routes.tableToExpression),
            ),
            ListTile(
              leading: const Icon(Icons.account_tree_outlined),
              title: Text(t.argumentValidator),
              onTap:
                  () => _open(sheetContext, context, Routes.argumentValidator),
            ),
            ListTile(
              leading: const Icon(Icons.calculate_outlined),
              title: Text(t.numberSystems),
              onTap: () => _open(sheetContext, context, Routes.numberSystems),
            ),
            ListTile(
              leading: const Icon(Icons.developer_board_outlined),
              title: Text(t.simTitle),
              onTap: () => _open(sheetContext, context, Routes.simulator),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: Text(t.settings),
              onTap: () => _open(sheetContext, context, Routes.settings),
            ),
          ],
        ),
  );
}

void _open(BuildContext sheetContext, BuildContext context, String route) {
  Navigator.pop(sheetContext);
  Navigator.pushNamed(context, route);
}
