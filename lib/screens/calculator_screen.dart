// THESIS: A compact guided instrument makes formal notation approachable; it refuses the dense scientific-calculator wall.
// OWN-WORLD: White/near-black Material surfaces, fine neutral outlines, 8–12dp corners, Noto Sans roles, and one accessible user-selected accent.
// STORY: Start from a real example, understand validity, edit with grouped controls, calculate, then carry the same expression into an explained result.
// FIRST VIEWPORT: Compact app bar, recent expressions, large editor, Basic/Advanced control, unified keypad sheet, full-width Calculate action, stable ad slot, and four-destination navigation.
// FORM: Guided workbench structure, grounded candidate 6, seed d7d1ab7b; approved comp .impeccable/mocks/calculator-c-compact-instrument.png.
// FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, and DESIGN.md
import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tablas_de_verdad_2025/const/calculator.dart';
import 'package:tablas_de_verdad_2025/const/routes.dart';
import 'package:tablas_de_verdad_2025/db/database.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/screens/ad_mob_service.dart';
import 'package:tablas_de_verdad_2025/utils/ads.dart';
import 'package:tablas_de_verdad_2025/utils/go_to_solution.dart';
import 'package:tablas_de_verdad_2025/utils/show_pro_version_dialog.dart';
import 'package:tablas_de_verdad_2025/utils/show_snackbar.dart';
import 'package:tablas_de_verdad_2025/utils/utils.dart';
import 'package:tablas_de_verdad_2025/sheets/discord_promo_sheet.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';
import 'package:tablas_de_verdad_2025/widget/banner_ad_widget.dart';
import 'package:tablas_de_verdad_2025/widget/app_navigation_bar.dart';

import 'package:tablas_de_verdad_2025/widget/drawer.dart';
import 'package:tablas_de_verdad_2025/widget/keypad.dart';
import 'package:tablas_de_verdad_2025/widget/pro_icon.dart';
import 'package:tablas_de_verdad_2025/utils/rewarded_ad_helper.dart';

import 'package:tablas_de_verdad_2025/utils/ghost_text_controller.dart';
import 'package:tablas_de_verdad_2025/utils/expression_validator.dart';
import 'package:tablas_de_verdad_2025/utils/keypad_input.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class CalculatorScreen extends StatefulWidget {
  final String? initialExpression;
  const CalculatorScreen({super.key, this.initialExpression});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _controller = GhostTextEditingController(text: "");
  final _focusNode = FocusNode();
  Case _case = Case.lower;
  late AppLocalizations _localization;
  late Settings _settings;
  late Ads ads;
  late RewardedAdHelper rewardedAdHelper;
  ValidationResult _validation = const ValidationResult(ValidationStatus.empty);
  bool _localizationReady = false;
  List<String> _recentExpressions = const [];

  @override
  void initState() {
    super.initState();
    setRandomExpression();
    ads = Ads(AdmobService.getVideoId());
    rewardedAdHelper = RewardedAdHelper();

    if (widget.initialExpression != null &&
        widget.initialExpression!.isNotEmpty) {
      setExpression(widget.initialExpression!);
    }

    _controller.addListener(_onExpressionChanged);
    _loadRecentExpressions();
  }

  Future<void> _loadRecentExpressions() async {
    try {
      final history = await getHistory();
      if (mounted) {
        setState(() => _recentExpressions = history.take(4).toList());
      }
    } catch (error) {
      debugPrint('Recent expressions unavailable: $error');
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onExpressionChanged);
    rewardedAdHelper.dispose();
    ads.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onExpressionChanged() {
    // Remove spaces from the input automatically
    final text = _controller.text;
    if (text.contains(' ')) {
      final newText = text.replaceAll(' ', '');
      final selection = _controller.selection;
      _controller.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(
          offset:
              selection.baseOffset > newText.length
                  ? newText.length
                  : (selection.baseOffset < 0 ? 0 : selection.baseOffset),
        ),
      );
      // Return early because the value update will trigger another listener call
      return;
    }

    if (!_localizationReady) return;
    final t = _localization;
    final result = ExpressionValidator.validate(
      _controller.text,
      validationMsgUnmatched: t.validationUnmatched,
      validationMsgMissingOperand: t.validationMissingOperand,
      validationMsgMissingOperator: t.validationMissingOperator,
      validationMsgTrailingOp: t.validationTrailingOp,
      validationMsgValid: t.validationValid,
    );
    if (result.status != _validation.status ||
        result.hint != _validation.hint) {
      setState(() => _validation = result);
    }
  }

  void setRandomExpression() {
    final randomExpression = getRandomExpression();
    _controller.text = randomExpression;
    _controller.selection = TextSelection.collapsed(
      offset: randomExpression.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    _localization = AppLocalizations.of(context)!;
    _settings = context.watch<Settings>();
    final scheme = Theme.of(context).colorScheme;

    // First build: enable validation and run initial check
    if (!_localizationReady) {
      _localizationReady = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _onExpressionChanged();
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_localization.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            tooltip: _localization.shareExpression,
            onPressed: _shareExpression,
          ),
          if (!_settings.isProVersion)
            ProIconButton(
              onPressed: () {
                showProVersionDialog(context, _settings, _localization);
              },
            ),
        ],
      ),
      bottomNavigationBar:
          useNavigationRail(context)
              ? null
              : const AppNavigationBar(selectedIndex: 0),
      drawer: AppDrawer(
        isPro: _settings.isProVersion,
        onUpgrade: () async {
          await showProVersionDialog(context, _settings, _localization);
        },
        onLogout: () {},
        onExpressionSelected: (String expr) {
          _controller.text = expr;
        },
      ),
      body: SafeArea(
        top: false,
        child: Row(
          children: [
            if (useNavigationRail(context))
              const AppNavigationRail(selectedIndex: 0),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Column(
                    children: [
                      _buildRecentExpressions(scheme),
                      _buildExpressionEditor(scheme),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: SegmentedButton<KeypadMode>(
                          showSelectedIcon: false,
                          segments: [
                            ButtonSegment(
                              value: KeypadMode.simple,
                              label: Text(_localization.simple_mode),
                            ),
                            ButtonSegment(
                              value: KeypadMode.advanced,
                              label: Text(_localization.advanced_mode),
                            ),
                          ],
                          selected: {_settings.keypadMode},
                          onSelectionChanged:
                              (value) =>
                                  _settings.update(keypadMode: value.first),
                        ),
                      ),
                      Expanded(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerLow,
                            border: Border(
                              top: BorderSide(color: scheme.outlineVariant),
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          child: TruthKeypad(
                            onTap: _insert,
                            onBackspace: _backspace,
                            onClear: () => _controller.clear(),
                            onToggleAa: _toggleCase,
                            onEvaluate: _evaluate,
                            calculatorCase: _case,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          border: Border.all(color: scheme.outlineVariant),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child:
                            _settings.isProVersion
                                ? null
                                : Center(child: BannerAdWidget()),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentExpressions(ColorScheme scheme) {
    final expressions =
        <String>[
          _controller.text,
          ..._recentExpressions.where((item) => item != _controller.text),
        ].where((item) => item.isNotEmpty).take(4).toList();
    return SizedBox(
      height: 76,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        scrollDirection: Axis.horizontal,
        itemCount: expressions.length + 2,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == expressions.length + 1) {
            return IconButton.outlined(
              tooltip: _localization.expressionLibrary,
              onPressed: () => Navigator.pushNamed(context, Routes.library),
              icon: const Icon(Icons.chevron_right_rounded),
            );
          }
          if (index == expressions.length) {
            return SizedBox(
              width: 180,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, Routes.library),
                icon: const Icon(Icons.history_rounded),
                label: Text(
                  _localization.expressionLibrary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          }
          final expression = expressions[index];
          final selected = expression == _controller.text;
          return SizedBox(
            width: 150,
            child: Material(
              color:
                  selected ? scheme.primaryContainer : scheme.surfaceContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: selected ? scheme.primary : scheme.outlineVariant,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => setExpression(expression),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.history_rounded,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          expression,
                          maxLines: 1,
                          style: const TextStyle(
                            fontFamily: 'DejaVuSans',
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExpressionEditor(ColorScheme scheme) {
    final statusColor =
        _validation.isValid
            ? successColor(scheme)
            : _validation.isIncomplete
            ? scheme.onSurfaceVariant
            : scheme.error;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            keyboardType: TextInputType.none,
            showCursor: true,
            autocorrect: false,
            decoration: InputDecoration(
              hintText: _localization.emptyExpression,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
            style: TextStyle(
              fontSize: 42,
              height: 1.15,
              fontWeight: FontWeight.w500,
              color: scheme.onSurface,
              fontFamily: 'DejaVuSans',
            ),
          ),
          if (!_validation.isEmpty)
            Semantics(
              liveRegion: true,
              child: Row(
                children: [
                  Icon(
                    _validation.isValid
                        ? Icons.check_circle_outline_rounded
                        : _validation.isIncomplete
                        ? Icons.info_outline_rounded
                        : Icons.error_outline_rounded,
                    size: 18,
                    color: statusColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _validation.hint ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void setExpression(String expression) {
    _controller.text = expression;
    _controller.selection = TextSelection.collapsed(offset: expression.length);
  }

  void _shareExpression() {
    final expression = _controller.text;
    if (expression.isEmpty) {
      showSnackBarMessage(context, _localization.emptyExpression);
      return;
    }

    final encoded = Uri.encodeComponent(expression);
    final link = 'https://tablasdeverdad.app/calculadora?expression=$encoded';

    SharePlus.instance.share(ShareParams(text: link));

    Analytics.instance.logEvent('expression_shared');
  }

  void _insert(String txt) {
    if (!_focusNode.hasFocus) _focusNode.requestFocus();

    _controller.value = KeypadInput.insert(
      text: _controller.text,
      selection: _controller.selection,
      rawPiece: txt,
      keyboardCase: _case,
    );
  }

  void _backspace() {
    if (!_focusNode.hasFocus) _focusNode.requestFocus();
    if (_controller.text.isEmpty) return;

    final sel = _controller.selection;
    if (sel.end < 0 || sel.start < 0) {
      return;
    }
    if (sel.start == sel.end && sel.start > 0) {
      // sin selección
      final newStart = sel.start - 1;
      _controller.text = _controller.text.replaceRange(newStart, sel.start, '');
      _controller.selection = TextSelection.collapsed(offset: newStart);
    } else {
      // con selección
      _controller.text = _controller.text.replaceRange(sel.start, sel.end, '');
      _controller.selection = TextSelection.collapsed(offset: sel.start);
    }
  }

  Case switchCase() {
    _case = _case == Case.lower ? Case.upper : Case.lower;

    return _case;
  }

  void _toggleCase() {
    setState(() {
      Case newCase = switchCase();
      if (newCase == Case.lower) {
        _controller.text = _controller.text.toLowerCase();
      } else {
        _controller.text = _controller.text.toUpperCase();
      }
    });
  }

  void _evaluate() async {
    final expression = _controller.text;

    if (expression.isEmpty) {
      showSnackBarMessage(context, _localization.emptyExpression);
      return;
    }

    // Verificar operadores premium: 3 usos gratis/día, luego rewarded o Pro
    if (!_settings.isProVersion && _containsPremiumOperators(expression)) {
      if (_settings.hasFreePremmiumUsesRemaining()) {
        // Tiene usos gratuitos: consumir uno y continuar
        await _settings.consumeFreePremiumUse();
      } else {
        // Sin usos gratuitos: mostrar diálogo de rewarded/Pro
        final shouldContinue = await _showPremiumOperatorDialog();
        if (!shouldContinue) return;
      }
    }

    List<String> history = await getHistory();
    if (!history.contains(expression)) {
      await saveExpression(expression);
      _loadRecentExpressions();
    }

    await _settings.incrementOperationsCount();

    // Analytics: track calculation
    Analytics.instance.logExpressionCalculated(expression);

    // Navegar a resultados y esperar a que el usuario regrese
    await goToResult(context, expression, _localization);

    // Mostrar ad intersticial al regresar (pausa natural, menos invasivo)
    if (_settings.shouldShowInterstitialAd()) {
      ads.showInterstitialAd();
      _settings.markFullscreenAdShown();
    }

    // El review ya no se pide por contador de cálculos: se pide en un momento
    // de éxito (primer K-map / primera simplificación) — ver TruthTableResultScreen.

    // Mostrar promo de Discord tras la 5ta evaluación (una sola vez)
    if (context.mounted) {
      final showDiscord = await shouldShowDiscordPromo(
        _settings.operationsCount,
      );
      if (showDiscord && context.mounted) {
        showDiscordPromoSheet(context);
      }
    }
  }

  bool _containsPremiumOperators(String expression) {
    return kPremiumOperators.any((op) => expression.contains(op));
  }

  Future<bool> _showPremiumOperatorDialog() async {
    final scheme = Theme.of(context).colorScheme;
    final remaining = _settings.remainingFreePremiumUses;

    return await showDialog<bool>(
          context: context,
          builder:
              (ctx) => Dialog(
                backgroundColor: scheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                insetPadding: const EdgeInsets.symmetric(horizontal: 28),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Icon
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: scheme.surfaceContainer,
                        ),
                        child: Icon(
                          Icons.lock_outline_rounded,
                          color: scheme.primary,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Title
                      Text(
                        _localization.premiumOperator,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Message
                      Text(
                        _localization.premiumOperatorMessage,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: scheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Remaining uses indicator
                      if (remaining > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _localization.expressionsRemaining(remaining),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      const SizedBox(height: 24),
                      // Watch video button
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            Navigator.pop(ctx, false);
                            final success =
                                await rewardedAdHelper.showRewardedAd();
                            if (success) {
                              _settings.markFullscreenAdShown();
                              if (mounted) _evaluateAfterReward();
                            } else {
                              if (mounted) {
                                showSnackBarMessage(
                                  context,
                                  _localization.adNotAvailable,
                                );
                              }
                            }
                          },
                          icon: const Icon(Icons.play_circle_outline_rounded),
                          label: Text(_localization.watchVideoFree),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Upgrade Pro button
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.pop(ctx, false);
                            showProVersionDialog(
                              context,
                              _settings,
                              _localization,
                            );
                          },
                          icon: const Icon(Icons.diamond_rounded, size: 18),
                          label: Text(
                            _settings.proPrice != null
                                ? '${_localization.upgradePro} · ${_settings.proPrice}'
                                : _localization.upgradePro,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Cancel
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(_localization.cancel),
                      ),
                    ],
                  ),
                ),
              ),
        ) ??
        false;
  }

  /// Evalúa la expresión directamente (tras ver rewarded ad, sin pedir de nuevo)
  void _evaluateAfterReward() async {
    final expression = _controller.text;
    if (expression.isEmpty) return;

    List<String> history = await getHistory();
    if (!history.contains(expression)) {
      await saveExpression(expression);
    }

    await _settings.incrementOperationsCount();

    await goToResult(context, expression, _localization);

    // Intersticial al regresar, respetando cooldown
    if (_settings.shouldShowInterstitialAd()) {
      ads.showInterstitialAd();
      _settings.markFullscreenAdShown();
    }

    // El review se pide en un momento de éxito dentro del resultado, no aquí.
  }
}
