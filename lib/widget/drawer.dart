import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/const/const.dart';
import 'package:tablas_de_verdad_2025/const/routes.dart';
import 'package:tablas_de_verdad_2025/dialogs/history_dialog.dart';
import 'package:tablas_de_verdad_2025/dialogs/favorites_dialog.dart';
import 'package:provider/provider.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/utils/open_support_chat.dart';
import 'package:tablas_de_verdad_2025/utils/show_pro_version_dialog.dart';
import 'package:tablas_de_verdad_2025/utils/show_rating_dialog.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';
import 'package:tablas_de_verdad_2025/utils/utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppDrawer extends StatelessWidget {
  final bool isPro;
  final VoidCallback onUpgrade;
  final VoidCallback onLogout;
  final void Function(String) onExpressionSelected;

  const AppDrawer({
    super.key,

    this.isPro = false,
    required this.onUpgrade,
    required this.onLogout,
    required this.onExpressionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();
    final scheme = Theme.of(context).colorScheme;

    return Drawer(
      backgroundColor: scheme.surface,
      child: Column(
        children: [
          // -- CUSTOM HEADER --
          _buildHeader(context, t),

          // -- ITEMS --
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _DrawerTile(
                  icon: Icons.history_rounded,
                  title: t.calculationHistory,
                  onTap: () async {
                    Navigator.pop(context);
                    final selectedExpr = await showDialog<String>(
                      context: context,
                      barrierDismissible: true,
                      builder: (_) => const HistoryDialog(),
                    );
                    if (selectedExpr != null) {
                      onExpressionSelected(selectedExpr);
                    }
                  },
                ),
                _DrawerTile(
                  icon: Icons.favorite_rounded,
                  title: t.favorites,
                  iconColor: Theme.of(context).colorScheme.error,
                  onTap: () async {
                    Navigator.pop(context);
                    final selectedExpr = await showDialog<String>(
                      context: context,
                      barrierDismissible: true,
                      builder: (_) => const FavoritesDialog(),
                    );
                    if (selectedExpr != null) {
                      onExpressionSelected(selectedExpr);
                    }
                  },
                ),
                _DrawerTile(
                  icon: Icons.auto_stories_outlined,
                  title: t.expressionLibrary,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.library);
                  },
                ),
                _DrawerTile(
                  icon: Icons.quiz_rounded,
                  title: t.practiceMode,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.practice);
                  },
                ),
                _DrawerTile(
                  icon: Icons.compare_arrows_rounded,
                  title: t.equivalenceChecker,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.equivalence);
                  },
                ),
                _DrawerTile(
                  icon: Icons.grid_on_rounded,
                  title: t.tableToExpression,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.tableToExpression);
                  },
                ),
                _DrawerTile(
                  icon: Icons.account_tree_rounded,
                  title: t.argumentValidator,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.argumentValidator);
                  },
                ),
                _DrawerTile(
                  icon: Icons.calculate_rounded,
                  title: t.numberSystems,
                  onTap: () {
                    Analytics.instance.logEvent('number_systems_open');
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.numberSystems);
                  },
                ),
                _DrawerTile(
                  icon: Icons.developer_board_outlined,
                  title: t.simTitle,
                  onTap: () {
                    Analytics.instance.logEvent('simulator_open');
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.simulator);
                  },
                ),
                _DrawerTile(
                  icon: FontAwesomeIcons.youtube,
                  title: t.youtubeChannel,
                  iconColor: Theme.of(context).colorScheme.error,
                  onTap: () {
                    visit(YOUTUBE_URL);
                  },
                ),
                _DrawerTile(
                  icon: FontAwesomeIcons.instagram,
                  title: t.instagramFollow,
                  iconColor: const Color(0xFFE1306C),
                  onTap: () {
                    visit(INSTAGRAM_URL, mode: LaunchMode.platformDefault);
                  },
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Divider(thickness: 0.5),
                ),
                _DrawerTile(
                  icon:
                      settings.isProVersion
                          ? Icons.support_agent_rounded
                          : Icons.lock_outline_rounded,
                  title: t.premiumSupport,
                  onTap: () {
                    if (settings.isProVersion) {
                      openSupportChat();
                    } else {
                      showProVersionDialog(context, settings, t);
                    }
                  },
                ),
                _DrawerTile(
                  icon: Icons.star_outline_rounded,
                  title: t.rateTheApp,
                  onTap: () {
                    Navigator.pop(context);
                    showRatingDialog(context);
                  },
                ),
                _DrawerTile(
                  icon: Icons.settings_outlined,
                  title: t.settings,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, Routes.settings);
                  },
                ),
              ],
            ),
          ),

          // -- BOTTOM CTA SECTION --
          if (!isPro) _buildUpgradeCard(context, t, settings),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations t) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.functions, color: scheme.onPrimary, size: 28),
              ),
              const SizedBox(width: 16),
              if (isPro)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'PRO',
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            t.appName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: scheme.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              final version =
                  snapshot.hasData ? "v${snapshot.data!.version}" : "...";
              return Text(
                version,
                style: TextStyle(
                  fontSize: 12,
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUpgradeCard(
    BuildContext context,
    AppLocalizations t,
    Settings settings,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.pop(context);
            onUpgrade();
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.diamond_rounded, color: scheme.onPrimary, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.upgradePro,
                        style: TextStyle(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        t.fullFeatureAccess,
                        style: TextStyle(
                          color: scheme.onPrimary.withValues(alpha: 0.8),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: scheme.onPrimary,
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final dynamic icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;

  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        leading:
            icon is IconData
                ? Icon(
                  icon,
                  color:
                      iconColor ??
                      (Theme.of(context).colorScheme.onSurfaceVariant),
                  size: 22,
                )
                : FaIcon(icon as IconData, color: iconColor, size: 20),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color:
                isDark ? Colors.white.withValues(alpha: 0.9) : Colors.black87,
            letterSpacing: -0.2,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: onTap,
        dense: true,
        visualDensity: const VisualDensity(vertical: -1),
      ),
    );
  }
}
