import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/const/routes.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _version = '...';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _version = '${packageInfo.version} (${packageInfo.buildNumber})';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<Settings>();
    final t = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: Text(
          t.settingsTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _SectionHeader(title: t.appearance),
          _SettingsCard(
            children: [
              _SettingTile(
                icon: Icons.dark_mode_outlined,
                title: t.darkMode,
                trailing: Switch.adaptive(
                  value: s.isDarkMode(context),
                  onChanged:
                      (val) => context.read<Settings>().update(
                        themeMode: val ? ThemeMode.dark : ThemeMode.light,
                      ),
                ),
              ),
              const Divider(indent: 16, endIndent: 16, height: 1),
              _PreferenceSection(
                title: t.appearance,
                child: _buildAccentPicker(context, s, t),
              ),
              const Divider(indent: 16, endIndent: 16, height: 1),
              _SettingTile(
                icon: Icons.language_outlined,
                title: t.language,
                subtitle: _getLanguageName(s.locale.languageCode),
                onTap: () => _showLanguagePicker(context, s),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: t.preferences),
          _SettingsCard(
            children: [
              _PreferenceSection(
                title: t.settings_mode,
                child: SegmentedButton<KeypadMode>(
                  style: SegmentedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    selectedBackgroundColor: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.1),
                    selectedForegroundColor:
                        Theme.of(context).colorScheme.primary,
                    side: BorderSide(
                      color: Theme.of(
                        context,
                      ).colorScheme.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  segments: [
                    ButtonSegment(
                      value: KeypadMode.simple,
                      label: Text(t.simple_mode),
                      icon: const Icon(Icons.dialpad),
                    ),
                    ButtonSegment(
                      value: KeypadMode.advanced,
                      label: Text(t.advanced_mode),
                      icon: const Icon(Icons.calculate),
                    ),
                  ],
                  selected: {s.keypadMode},
                  onSelectionChanged: (Set<KeypadMode> newSelection) {
                    context.read<Settings>().update(
                      keypadMode: newSelection.first,
                    );
                  },
                ),
              ),
              const Divider(indent: 16, endIndent: 16, height: 1),
              _PreferenceSection(
                title: t.truthValues,
                child: SegmentedButton<TruthFormat>(
                  style: SegmentedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    selectedBackgroundColor: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.1),
                    selectedForegroundColor:
                        Theme.of(context).colorScheme.primary,
                    side: BorderSide(
                      color: Theme.of(
                        context,
                      ).colorScheme.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  segments: [
                    ButtonSegment(value: TruthFormat.vf, label: Text(t.t_f)),
                    ButtonSegment(
                      value: TruthFormat.binary,
                      label: const Text('1 / 0'),
                    ),
                  ],
                  selected: {s.truthFormat},
                  onSelectionChanged: (Set<TruthFormat> newSelection) {
                    context.read<Settings>().update(
                      truthFormat: newSelection.first,
                    );
                  },
                ),
              ),
              const Divider(indent: 16, endIndent: 16, height: 1),
              _SettingTile(
                icon: Icons.vibration_outlined,
                title: t.hapticFeedback,
                trailing: Switch.adaptive(
                  value: s.hapticsEnabled,
                  onChanged:
                      (val) =>
                          context.read<Settings>().update(hapticsEnabled: val),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: t.about),
          _SettingsCard(
            children: [
              _SettingTile(
                icon: Icons.privacy_tip_outlined,
                title: t.privacyPolicy,
                onTap: () => Navigator.pushNamed(context, Routes.privacy),
                showArrow: true,
              ),
              _SettingTile(
                icon: Icons.restore_outlined,
                title: t.resetDefaults,
                onTap: () => _showResetConfirmation(context, s, t),
                titleColor: Theme.of(context).colorScheme.error,
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            '${t.appName} $_version',
            textAlign: TextAlign.center,
            style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildAccentPicker(
    BuildContext context,
    Settings settings,
    AppLocalizations t,
  ) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final color in kAccentColorPresets)
          Semantics(
            label:
                '${t.appearance} #${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}',
            button: true,
            selected: settings.accentColorValue == color.toARGB32(),
            child: InkWell(
              onTap: () => settings.update(accentColor: color),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        settings.accentColorValue == color.toARGB32()
                            ? Theme.of(context).colorScheme.onSurface
                            : Theme.of(context).colorScheme.outline,
                    width:
                        settings.accentColorValue == color.toARGB32() ? 3 : 1,
                  ),
                ),
                child:
                    settings.accentColorValue == color.toARGB32()
                        ? Icon(
                          Icons.check,
                          color:
                              ThemeData.estimateBrightnessForColor(color) ==
                                      Brightness.dark
                                  ? Colors.white
                                  : Colors.black,
                        )
                        : null,
              ),
            ),
          ),
        IconButton.outlined(
          tooltip: t.appearance,
          onPressed: () => _showCustomAccentDialog(context, settings, t),
          icon: const Icon(Icons.palette_outlined),
        ),
      ],
    );
  }

  Future<void> _showCustomAccentDialog(
    BuildContext context,
    Settings settings,
    AppLocalizations t,
  ) async {
    final controller = TextEditingController(
      text:
          settings.accentColorValue
              .toRadixString(16)
              .padLeft(8, '0')
              .substring(2)
              .toUpperCase(),
    );
    String? error;
    await showDialog<void>(
      context: context,
      builder:
          (dialogContext) => StatefulBuilder(
            builder:
                (context, setDialogState) => AlertDialog(
                  title: Text(t.appearance),
                  content: TextField(
                    controller: controller,
                    autofocus: true,
                    maxLength: 6,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      prefixText: '#',
                      labelText: 'RRGGBB',
                      errorText: error,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: Text(t.cancel),
                    ),
                    FilledButton(
                      onPressed: () {
                        final hex = controller.text.trim();
                        if (!RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(hex)) {
                          setDialogState(() => error = '#RRGGBB');
                          return;
                        }
                        settings.update(
                          accentColor: Color(int.parse('FF$hex', radix: 16)),
                        );
                        Navigator.pop(dialogContext);
                      },
                      child: Text(t.ok),
                    ),
                  ],
                ),
          ),
    );
    controller.dispose();
  }

  void _showResetConfirmation(
    BuildContext context,
    Settings s,
    AppLocalizations t,
  ) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(t.confirmReset),
            content: Text(t.confirmResetDesc),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.cancel),
              ),
              FilledButton(
                onPressed: () {
                  s.reset();
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError,
                ),
                child: Text(t.ok),
              ),
            ],
          ),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'es':
        return 'Español';
      case 'en':
        return 'English';
      case 'pt':
        return 'Português';
      case 'fr':
        return 'Français';
      case 'de':
        return 'Deutsch';
      case 'hi':
        return 'हिन्दी';
      case 'ru':
        return 'Русский';
      case 'it':
        return 'Italiano';
      case 'zh':
        return '中文 (简体)';
      case 'ja':
        return '日本語';
      default:
        return code;
    }
  }

  void _showLanguagePicker(BuildContext context, Settings s) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  AppLocalizations.of(context)!.language,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    _LangOption(
                      code: 'es',
                      label: 'Español',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'en',
                      label: 'English',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'fr',
                      label: 'Français',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'de',
                      label: 'Deutsch',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'pt',
                      label: 'Português',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'it',
                      label: 'Italiano',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'ru',
                      label: 'Русский',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'hi',
                      label: 'हिन्दी',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'zh',
                      label: '中文 (简体)',
                      current: s.locale.languageCode,
                    ),
                    _LangOption(
                      code: 'ja',
                      label: '日本語',
                      current: s.locale.languageCode,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8, top: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.8),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showArrow;
  final Color? titleColor;

  const _SettingTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.showArrow = false,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 22,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color:
                          titleColor ??
                          (Theme.of(context).colorScheme.onSurface),
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
            if (showArrow)
              Icon(
                Icons.chevron_right_rounded,
                color: Theme.of(context).colorScheme.outline,
              ),
          ],
        ),
      ),
    );
  }
}

class _PreferenceSection extends StatelessWidget {
  final String title;
  final Widget child;
  const _PreferenceSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: child),
        ],
      ),
    );
  }
}

class _LangOption extends StatelessWidget {
  final String code;
  final String label;
  final String current;

  const _LangOption({
    required this.code,
    required this.label,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = code == current;
    return ListTile(
      title: Text(label),
      trailing:
          isSelected
              ? Icon(
                Icons.check_circle,
                color: successColor(Theme.of(context).colorScheme),
              )
              : null,
      onTap: () {
        context.read<Settings>().update(locale: Locale(code));
        Navigator.pop(context);
      },
    );
  }
}
