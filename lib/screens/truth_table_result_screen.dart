import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/widget/circuit_panel.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tablas_de_verdad_2025/class/step_proccess.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/const.dart';
import 'package:tablas_de_verdad_2025/db/database.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/screens/ad_mob_service.dart';
import 'package:tablas_de_verdad_2025/screens/truth_table_pdf_viewer.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';
import 'package:tablas_de_verdad_2025/utils/share_image.dart';
import 'package:tablas_de_verdad_2025/utils/rating_helper.dart';
import 'package:tablas_de_verdad_2025/utils/show_rating_dialog.dart';
import 'package:tablas_de_verdad_2025/utils/get_cell_value.dart';
import 'package:tablas_de_verdad_2025/model/operator_theory.dart';
import 'package:tablas_de_verdad_2025/utils/normal_form_converter.dart';
import 'package:tablas_de_verdad_2025/class/karnaugh_map.dart';
import 'package:tablas_de_verdad_2025/class/logic_simplifier.dart';
import 'package:tablas_de_verdad_2025/widget/karnaugh_map_view.dart';
import 'package:tablas_de_verdad_2025/widget/theory_card.dart';
import 'package:provider/provider.dart';
import 'package:tablas_de_verdad_2025/utils/utils.dart';

/// Model that represents a single step in the truth‑table resolution
/// (e.g. conjunction, negation, implication, etc.).
class TruthTableStep {
  final String title; // e.g. "Paso 1 · Conjunción"
  final StepProcess stepProcess;
  final List<String>
  headers; // column headers, usually the atomic propositions and the current expression
  final List<List<String>>
  rows; // each inner list must have the same length as [headers]

  const TruthTableStep({
    required this.title,
    required this.headers,
    required this.rows,
    required this.stepProcess,
  });
}

/// Screen that renders the step‑by‑step resolution of a truth table.
///
/// It receives the [steps] computed by your algorithm and displays each one
/// inside an [ExpansionTile], so the user can expand or collapse any step at will.
class TruthTableResultScreen extends StatefulWidget {
  final TruthTable truthTable;
  final List<TruthTableStep> steps;

  final VoidCallback?
  onRestart; // optional: to let the user calculate a new expression

  final String? expression;

  const TruthTableResultScreen({
    super.key,
    required this.steps,
    required this.truthTable,
    this.expression,
    this.onRestart,
  });

  @override
  State<TruthTableResultScreen> createState() => _TruthTableResultScreenState();
}

class _TruthTableResultScreenState extends State<TruthTableResultScreen>
    with SingleTickerProviderStateMixin {
  late AppLocalizations _localization;
  late Settings _settings;
  late TabController _tabController;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final expr = widget.expression ?? widget.truthTable.infix;
    try {
      final fav = await isFavorite(expr);
      if (mounted) setState(() => _isFavorite = fav);
    } catch (_) {
      // The favorites DB is a nicety: if it can't be read, the result screen
      // still works and the heart just starts empty.
    }
  }

  Future<void> _toggleFavorite() async {
    final expr = widget.expression ?? widget.truthTable.infix;
    if (_isFavorite) {
      await deleteFavorite(expr);
    } else {
      await saveFavorite(expr);
      Analytics.instance.logFavoriteAdded(expr);
    }
    if (mounted) {
      setState(() => _isFavorite = !_isFavorite);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isFavorite
                ? _localization.addedToFavorites
                : _localization.removedFromFavorites,
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _localization = AppLocalizations.of(context)!;
    _settings = context.watch<Settings>();
    final isDark = _settings.isDarkMode(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_localization.result),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: _isFavorite ? Theme.of(context).colorScheme.primary : null,
            ),
            tooltip: _localization.favorites,
          ),
          IconButton(
            onPressed: () {
              final expr = widget.expression ?? widget.truthTable.infix;
              final expression = expr;
              final encoded = Uri.encodeComponent(expression);
              final link =
                  'https://tablasdeverdad.app/calculadora?expression=$encoded';
              SharePlus.instance.share(ShareParams(text: link));
              Analytics.instance.logEvent('expression_shared');
            },

            icon: const Icon(Icons.share_outlined),
            tooltip: 'Share',
          ),
          IconButton(
            onPressed: () {
              visit(YOUTUBE_URL);
            },
            icon: const FaIcon(FontAwesomeIcons.youtube, color: Colors.red),
            tooltip: 'YouTube',
          ),
          IconButton(
            onPressed: () {
              Analytics.instance.logPdfExported();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) =>
                          PdfViewerScreen(truthTable: widget.truthTable),
                ),
              );
            },
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'PDF',
          ),
        ],
      ),
      body: Column(
        children: [
          // Top area: expression label + result banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              children: [
                if (widget.expression != null) ...[
                  _inputLabel(isDark),
                  const SizedBox(height: 16),
                ],
                _FinalResultBanner(
                  type: widget.truthTable.tipo,
                  label: getType(widget.truthTable.tipo),
                  onTap: () {
                    _showTypeExplanationSheet(context, widget.truthTable.tipo);
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          // Tab bar
          TabBar(
            controller: _tabController,
            labelColor: scheme.primary,
            unselectedLabelColor:
                Theme.of(context).colorScheme.onSurfaceVariant,
            indicatorColor: scheme.primary,
            isScrollable: true,
            tabAlignment: TabAlignment.center,
            tabs: [
              Tab(text: _localization.steps),
              Tab(text: _localization.fullTable),
              Tab(text: _localization.simplificationTab),
              Tab(text: _localization.normalForms),
              Tab(text: _localization.karnaughTab),
              Tab(text: _localization.circuitTab),
            ],
          ),
          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab 1: Steps
                ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  children: [
                    ...widget.steps.asMap().entries.map((entry) {
                      int index = entry.key;
                      var step = entry.value;
                      return _StepTile(step: step, index: index + 1);
                    }),
                  ],
                ),
                // Tab 2: Final Table
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _RowCountCard(truthTable: widget.truthTable),
                      const SizedBox(height: 16),
                      _FinalTableWidget(truthTable: widget.truthTable),
                    ],
                  ),
                ),
                // Tab 3: Step-by-step simplification with laws
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: _SimplificationTab(truthTable: widget.truthTable),
                ),
                // Tab 4: Normal Forms (FND / FNC)
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: _NormalFormsTab(
                    truthTable: widget.truthTable,
                    expression: widget.expression,
                  ),
                ),
                // Tab 5: Karnaugh map
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: _KarnaughTab(truthTable: widget.truthTable),
                ),
                // Tab 6: Logic circuit (gated like the other advanced tabs)
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: _CircuitTab(truthTable: widget.truthTable),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String getType(TruthTableType type) {
    switch (type) {
      case TruthTableType.tautology:
        return _localization.tautology;
      case TruthTableType.contradiction:
        return _localization.contradiction;
      case TruthTableType.contingency:
        return _localization.contingency;
    }
  }

  String getDescription(TruthTableType type) {
    switch (type) {
      case TruthTableType.tautology:
        return _localization.tautology_description;
      case TruthTableType.contradiction:
        return _localization.contradiction_description;
      case TruthTableType.contingency:
        return _localization.contingency_description;
    }
  }

  void _showTypeExplanationSheet(BuildContext context, TruthTableType type) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final title = getType(type);
    final description = getDescription(type);

    Color baseColor;
    IconData icon;
    switch (type) {
      case TruthTableType.tautology:
        baseColor = successColor(Theme.of(context).colorScheme);
        icon = Icons.check_circle_rounded;
        break;
      case TruthTableType.contradiction:
        baseColor = Theme.of(context).colorScheme.error;
        icon = Icons.cancel_rounded;
        break;
      case TruthTableType.contingency:
        baseColor = Theme.of(context).colorScheme.onSurfaceVariant;
        icon = Icons.help_rounded;
        break;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder:
          (_) => Container(
            padding: EdgeInsets.fromLTRB(
              24,
              8,
              24,
              MediaQuery.of(context).padding.bottom + 24,
            ),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Drag handle
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  // Icon
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: baseColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: baseColor, size: 36),
                  ),
                  const SizedBox(height: 16),
                  // Title
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Expression
                  Text(
                    widget.expression ?? widget.truthTable.infix,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Courier',
                      color: baseColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Description
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Stats row
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _statChip(
                          _localization.propositions,
                          '${widget.truthTable.variables.length}',
                          isDark,
                        ),
                        _statChip(
                          _localization.numberOfRows,
                          '${widget.truthTable.totalRows}',
                          isDark,
                        ),
                        _statChip(
                          _localization.steps,
                          '${widget.steps.length}',
                          isDark,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Widget _statChip(String label, String value, bool isDark) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _inputLabel(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _localization.expression.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.expression!,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
              fontFamily: 'Courier',
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  final TruthTableStep step;
  final int index;

  const _StepTile({required this.step, required this.index});

  @override
  Widget build(BuildContext context) {
    AppLocalizations localization = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: const RoundedRectangleBorder(side: BorderSide.none),
        collapsedShape: const RoundedRectangleBorder(side: BorderSide.none),
        leading: CircleAvatar(
          radius: 12,
          backgroundColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.1),
          child: Text(
            '$index',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        title: Text(
          step.stepProcess.operator.getLocalizedName(localization.localeName),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: _buildSubTitle(context),
        children: [
          // Theory explanation card
          Builder(
            builder: (ctx) {
              final locale = AppLocalizations.of(ctx)!.localeName;
              final theory = OperatorTheory.forOperator(
                step.stepProcess.operator,
                locale,
              );
              if (theory == null) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TheoryCard(
                  theory: theory,
                  operatorName: step.stepProcess.operator.getLocalizedName(
                    locale,
                  ),
                ),
              );
            },
          ),
          const Divider(height: 1, thickness: 0.5),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: _TruthTableDataTable(headers: step.headers, rows: step.rows),
          ),
        ],
      ),
    );
  }

  Widget _buildSubTitle(BuildContext context) {
    final op = step.stepProcess.operator.value;
    final v1 = StepProcess.displayOperand(step.stepProcess.variable1);
    final v2 = StepProcess.displayOperand(step.stepProcess.variable2);

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          if (step.stepProcess.isSingleVariable) ...[
            Text(
              op,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Text(
              " $v1",
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ] else ...[
            Text(
              "$v1 ",
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              op,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Text(
              " $v2",
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Shared DataTable builder used by both step tables and the final table.
/// When [highlightLastColumn] is true, the last column header is styled in
/// The themed primary column and its cell text are bolder in the full table.
class _TruthTableDataTable extends StatelessWidget {
  final List<String> headers;
  final List<List<String>> rows;
  final bool highlightLastColumn;

  const _TruthTableDataTable({
    required this.headers,
    required this.rows,
    this.highlightLastColumn = false,
  });

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<Settings>();
    final localization = AppLocalizations.of(context)!;
    final lastCol = headers.length - 1;

    // Rows/heading have fixed heights (40/44), so unbounded system font scaling
    // clips cell text. Honor scaling up to 1.5× — beyond that the dense grid
    // breaks; the user can still zoom the screen for more.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.5,
      child: DataTable(
        headingRowHeight: 44,
        dataRowMinHeight: 32,
        dataRowMaxHeight: 40,
        horizontalMargin: 12,
        columnSpacing: 24,
        headingRowColor: WidgetStateProperty.all(
          Theme.of(context).colorScheme.surfaceContainerLow,
        ),
        border: TableBorder.all(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1,
          borderRadius: BorderRadius.circular(8),
        ),
        columns: [
          for (int i = 0; i < headers.length; i++)
            DataColumn(
              label: Expanded(
                child: Text(
                  headers[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color:
                        (highlightLastColumn && i == lastCol)
                            ? Theme.of(context).colorScheme.primary
                            : null,
                  ),
                ),
              ),
            ),
        ],
        rows: [
          for (final row in rows)
            DataRow(
              cells: [
                for (int i = 0; i < row.length; i++)
                  DataCell(
                    Center(
                      child: Text(
                        getCellValue(
                          localization.localeName,
                          settings.truthFormat,
                          row[i],
                        ),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              (highlightLastColumn && i == lastCol)
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                          color: _getCellColor(
                            row[i],
                            Theme.of(context).colorScheme,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  static Color? _getCellColor(String cell, ColorScheme scheme) {
    if (cell.toUpperCase() == 'V' || cell == '1') {
      return successColor(scheme);
    }
    if (cell.toUpperCase() == 'F' || cell == '0') {
      return scheme.error;
    }
    return null;
  }
}

class _FinalResultBanner extends StatelessWidget {
  final TruthTableType type;
  final String label;
  final VoidCallback onTap;

  const _FinalResultBanner({
    required this.type,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final localization = AppLocalizations.of(context)!;

    Color baseColor;
    IconData icon;

    switch (type) {
      case TruthTableType.tautology:
        baseColor = successColor(Theme.of(context).colorScheme);
        icon = Icons.check_circle_outline;
        break;
      case TruthTableType.contradiction:
        baseColor = Theme.of(context).colorScheme.error;
        icon = Icons.error_outline;
        break;
      case TruthTableType.contingency:
        baseColor = Theme.of(context).colorScheme.onSurfaceVariant;
        icon = Icons.help_outline;
        break;
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: baseColor.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: baseColor.withValues(alpha: 0.3)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: baseColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: baseColor, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          // Theme roles are already tuned per brightness.
                          color: baseColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            localization.more_info,
                            style: TextStyle(
                              fontSize: 12,
                              color:
                                  Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 10,
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Explains why the table has the number of rows it does: with `n`
/// propositions, each independently true or false, there are 2ⁿ combinations —
/// one per row. Many users don't know where the row count comes from.
class _RowCountCard extends StatelessWidget {
  final TruthTable truthTable;

  const _RowCountCard({required this.truthTable});

  /// Renders [n] as Unicode superscript digits (e.g. 12 → "¹²").
  static String _superscript(int n) {
    const sup = ['⁰', '¹', '²', '³', '⁴', '⁵', '⁶', '⁷', '⁸', '⁹'];
    return n.toString().split('').map((d) => sup[int.parse(d)]).join();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final vars = truthTable.variables.length;
    final rows = truthTable.totalRows;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.calculate_outlined,
            color: Theme.of(context).colorScheme.primary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.rowCountTitle(rows),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  t.rowCountExplanation(vars),
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                // Formula chip: 2ⁿ = rows
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Text(
                    '2${_superscript(vars)} = $rows',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'Courier',
                      color: Theme.of(context).colorScheme.primary,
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
}

/// Full truth‑table (all variables + all step columns).
class _FinalTableWidget extends StatelessWidget {
  final TruthTable truthTable;

  const _FinalTableWidget({required this.truthTable});

  @override
  Widget build(BuildContext context) {
    final ft = truthTable.finalTable;
    if (ft.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headers = ft[0];
    final dataRows = ft.sublist(1);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        boxShadow:
            isDark
                ? []
                : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: _TruthTableDataTable(
          headers: headers,
          rows: dataRows,
          highlightLastColumn: true,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tab 3 — Normal Forms (FND / FNC)
// ─────────────────────────────────────────────────────────────────────────────

/// Shows the Disjunctive Normal Form (FND) and Conjunctive Normal Form (FNC)
/// derived from the truth table.
///
/// Free users see an interstitial ad the first time they open this tab.
/// Pro users see everything immediately.
class _NormalFormsTab extends StatefulWidget {
  final TruthTable truthTable;
  final String? expression;

  const _NormalFormsTab({required this.truthTable, this.expression});

  @override
  State<_NormalFormsTab> createState() => _NormalFormsTabState();
}

class _NormalFormsTabState extends State<_NormalFormsTab> {
  NormalFormResult? _result;
  bool _adShown = false;

  @override
  void initState() {
    super.initState();
    _result = NormalFormConverter.convert(widget.truthTable);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();
    final isDark = settings.isDarkMode(context);
    final cs = Theme.of(context).colorScheme;
    final result = _result!;

    // ─── Too many variables guard ───
    if (result.tooManyVariables) {
      return _NormalFormInfoCard(
        icon: Icons.warning_amber_rounded,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        title: t.normalFormsTooManyVars(kMaxNormalFormVariables.toString()),
        subtitle: t.normalFormsTooManyVarsDesc,
        isDark: isDark,
      );
    }

    // ─── Ad gate for free users ───
    if (!settings.isProVersion && !_adShown) {
      return _InterstitialAdGate(
        title: t.normalFormsTitle,
        message: t.normalFormsAdGate,
        onUnlocked: () => setState(() => _adShown = true),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ─ Header explanation ─
        _NormalFormInfoCard(
          icon: Icons.auto_awesome_rounded,
          color: Theme.of(context).colorScheme.primary,
          title: t.normalFormsTitle,
          subtitle: t.normalFormsDescription,
          isDark: isDark,
        ),
        const SizedBox(height: 16),

        // ─ FND Card ─
        _NormalFormExpressionCard(
          label: t.dnfTitle,
          acronym: 'FND',
          description: t.dnfDescription,
          expression: result.dnf,
          fallbackMessage:
              widget.truthTable.tipo == TruthTableType.contradiction
                  ? t.dnfContradiction
                  : null,
          mintermCount: result.mintermIndices.length,
          termLabel: t.minterms,
          termIndices: result.mintermIndices,
          isDark: isDark,
          cs: cs,
        ),
        const SizedBox(height: 16),

        // ─ FNC Card ─
        _NormalFormExpressionCard(
          label: t.cnfTitle,
          acronym: 'FNC',
          description: t.cnfDescription,
          expression: result.cnf,
          fallbackMessage:
              widget.truthTable.tipo == TruthTableType.tautology
                  ? t.cnfTautology
                  : null,
          mintermCount: result.maxtermIndices.length,
          termLabel: t.maxterms,
          termIndices: result.maxtermIndices,
          isDark: isDark,
          cs: cs,
        ),

        const SizedBox(height: 16),

        // ─ Pro hint for free users ─
        if (!settings.isProVersion)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.star_rounded,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.normalFormsProHint,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Card showing a NF expression (FND or FNC) with copy‑to‑clipboard.
class _NormalFormExpressionCard extends StatelessWidget {
  final String label;
  final String acronym;
  final String description;
  final String? expression;
  final String? fallbackMessage;
  final int mintermCount;
  final String termLabel;
  final List<int> termIndices;
  final bool isDark;
  final ColorScheme cs;

  const _NormalFormExpressionCard({
    required this.label,
    required this.acronym,
    required this.description,
    required this.expression,
    required this.mintermCount,
    required this.termLabel,
    required this.termIndices,
    required this.isDark,
    required this.cs,
    this.fallbackMessage,
  });

  @override
  Widget build(BuildContext context) {
    // One accent per screen (DESIGN.md): FND and FNC are told apart by their
    // label, not by two extra brand colors.
    final Color accentColor = cs.primary;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.08),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    acronym,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: accentColor,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                // Term count badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$mintermCount $termLabel',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Description
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Text(
              description,
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          // Expression or fallback
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            child:
                expression != null
                    ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context).colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: accentColor.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SelectableText(
                            expression!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Courier',
                              height: 1.6,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Term indices
                          Text(
                            '$termLabel: ${termIndices.join(", ")}',
                            style: TextStyle(
                              fontSize: 11,
                              color:
                                  Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                    : Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              fallbackMessage ?? '—',
                              style: TextStyle(
                                fontSize: 13,
                                color:
                                    Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}

/// Informational card used for header explanations and warnings.
class _NormalFormInfoCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final bool isDark;

  const _NormalFormInfoCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Ad gate shown to non-Pro users before revealing a premium tab
/// (normal forms, Karnaugh map). Shows an interstitial ad when the user
/// taps the unlock button.
class _InterstitialAdGate extends StatefulWidget {
  final String title;
  final String message;
  final VoidCallback onUnlocked;

  const _InterstitialAdGate({
    required this.title,
    required this.message,
    required this.onUnlocked,
  });

  @override
  State<_InterstitialAdGate> createState() => _InterstitialAdGateState();
}

class _InterstitialAdGateState extends State<_InterstitialAdGate> {
  bool _loading = false;

  Future<void> _watchAdAndUnlock() async {
    setState(() => _loading = true);

    try {
      // Show interstitial ad
      await InterstitialAd.load(
        adUnitId: _getAdUnitId(),
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                ad.dispose();
                widget.onUnlocked();
              },
              onAdFailedToShowFullScreenContent: (
                InterstitialAd ad,
                AdError error,
              ) {
                ad.dispose();
                // Still unlock on failure (don't punish the user)
                widget.onUnlocked();
              },
            );
            ad.show();
          },
          onAdFailedToLoad: (LoadAdError error) {
            // If ad fails to load, unlock anyway
            widget.onUnlocked();
          },
        ),
      );
    } catch (_) {
      widget.onUnlocked();
    }
  }

  String _getAdUnitId() {
    if (IS_TESTING) {
      return 'ca-app-pub-3940256099942544/1033173712'; // Google test ID
    }
    return AdmobService.getVideoId(); // Production ID
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.lock_outline_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 48,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                widget.message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _loading ? null : _watchAdAndUnlock,
              icon:
                  _loading
                      ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      )
                      : const Icon(Icons.play_circle_outline_rounded),
              label: Text(t.watchVideoFree),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Requests an in-app review a beat after a "success moment" (first Karnaugh
/// map viewed / first real simplification), gated by the rated/never/cooldown
/// rules in [RatingHelper]. The short delay lets the result settle on screen
/// (and separates it from any interstitial a free user just dismissed) before
/// the prompt appears.
void scheduleMilestoneRating(BuildContext context) {
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!context.mounted) return;
    if (await RatingHelper.shouldShowOnMilestone() && context.mounted) {
      showRatingDialog(context);
    }
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// Tab 4 — Karnaugh map
// ─────────────────────────────────────────────────────────────────────────────

/// Shows the Karnaugh map with the minimal SOP / POS grouping highlighted,
/// plus the minimized expression and a legend of the groups.
///
/// Free users see an interstitial ad the first time they open this tab.
class _KarnaughTab extends StatefulWidget {
  final TruthTable truthTable;

  const _KarnaughTab({required this.truthTable});

  @override
  State<_KarnaughTab> createState() => _KarnaughTabState();
}

class _KarnaughTabState extends State<_KarnaughTab> {
  final _shareKey = GlobalKey();
  KarnaughForm _form = KarnaughForm.sop;
  KarnaughResult? _sop;
  KarnaughResult? _pos;
  bool _adShown = false;
  bool _supported = false;
  bool _ratingScheduled = false;

  @override
  void initState() {
    super.initState();
    final tt = widget.truthTable;
    final vars = tt.variables;
    _supported =
        vars.length >= kMinKarnaughVariables &&
        vars.length <= kMaxKarnaughVariables &&
        !vars.contains('0') &&
        !vars.contains('1');

    if (_supported) {
      final minterms = <int>{
        for (final row in tt.table)
          if (row.result == '1') row.index,
      };
      _sop = KarnaughSolver.solve(
        variables: vars,
        minterms: minterms,
        form: KarnaughForm.sop,
      );
      _pos = KarnaughSolver.solve(
        variables: vars,
        minterms: minterms,
        form: KarnaughForm.pos,
      );
      Analytics.instance.logEvent('karnaugh_map_viewed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();
    final isDark = settings.isDarkMode(context);

    // ─── Unsupported variable count guard ───
    if (!_supported) {
      return _NormalFormInfoCard(
        icon: Icons.warning_amber_rounded,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        title: t.karnaughUnsupportedVars,
        subtitle: t.karnaughUnsupportedVarsDesc,
        isDark: isDark,
      );
    }

    // ─── Ad gate for free users ───
    if (!settings.isProVersion && !_adShown) {
      return _InterstitialAdGate(
        title: t.karnaughTitle,
        message: t.karnaughAdGate,
        onUnlocked: () => setState(() => _adShown = true),
      );
    }

    // Success moment: the map is now on screen — maybe ask for a review.
    if (!_ratingScheduled) {
      _ratingScheduled = true;
      scheduleMilestoneRating(context);
    }

    final result = _form == KarnaughForm.sop ? _sop! : _pos!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ─ Header explanation ─
        _NormalFormInfoCard(
          icon: Icons.grid_on_rounded,
          color: Theme.of(context).colorScheme.primary,
          title: t.karnaughTitle,
          subtitle: t.karnaughDescription,
          isDark: isDark,
        ),
        const SizedBox(height: 16),

        // ─ SOP / POS toggle ─
        Center(
          child: SegmentedButton<KarnaughForm>(
            segments: const [
              ButtonSegment(value: KarnaughForm.sop, label: Text('SOP')),
              ButtonSegment(value: KarnaughForm.pos, label: Text('POS')),
            ],
            selected: {_form},
            onSelectionChanged:
                (selection) => setState(() => _form = selection.first),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            _form == KarnaughForm.sop
                ? t.karnaughSopDescription
                : t.karnaughPosDescription,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // ─ Map + expression, captured together for sharing ─
        RepaintBoundary(
          key: _shareKey,
          child: ColoredBox(
            color: Theme.of(context).colorScheme.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ─ The map ─
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                  child: KarnaughMapView(result: result, isDark: isDark),
                ),
                const SizedBox(height: 16),

                // ─ Minimized expression ─
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.karnaughMinimizedExpression,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _buildExpression(result, isDark),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed:
              () => ImageSharing.share(
                context,
                what: 'karnaugh',
                fileName: 'karnaugh.png',
                text: result.expression,
                image: () => captureBoundary(_shareKey),
              ),
          icon: const Icon(Icons.image_outlined),
          label: Text(t.shareImage),
        ),

        // ─ Group legend ─
        if (result.groups.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            t.karnaughGroupsTitle,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          ...result.groups.asMap().entries.map((entry) {
            final color = karnaughGroupColor(entry.key);
            final group = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      border: Border.all(color: color, width: 2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      group.term,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Courier',
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                  Text(
                    t.karnaughGroupCells(group.cells.length),
                    style: TextStyle(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          }),
        ] else ...[
          const SizedBox(height: 12),
          Text(
            t.karnaughConstant,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],

        const SizedBox(height: 16),

        // ─ Pro hint for free users ─
        if (!settings.isProVersion)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.star_rounded,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.normalFormsProHint,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  /// Minimized expression with each term tinted in its group color.
  Widget _buildExpression(KarnaughResult result, bool isDark) {
    final baseStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: 'Courier',
      height: 1.6,
      color: Theme.of(context).colorScheme.onSurface,
    );

    if (result.groups.isEmpty) {
      return SelectableText(result.expression, style: baseStyle);
    }

    final separator = result.form == KarnaughForm.sop ? ' ∨ ' : ' ∧ ';
    final spans = <TextSpan>[];
    for (int i = 0; i < result.groups.length; i++) {
      spans.add(
        TextSpan(
          text: result.groups[i].term,
          style: TextStyle(color: karnaughGroupColor(i)),
        ),
      );
      if (i < result.groups.length - 1) {
        spans.add(TextSpan(text: separator));
      }
    }

    return SelectableText.rich(TextSpan(style: baseStyle, children: spans));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tab 5 — Step-by-step simplification with logical laws
// ─────────────────────────────────────────────────────────────────────────────

/// Shows the algebraic simplification of the expression, one law per step
/// (De Morgan, absorption, complement, …), ending in the simplest form
/// the rewrite engine can reach.
///
/// Free users see an interstitial ad the first time they open this tab.
/// Logic circuit of the expression. Premium like Simplify / Normal forms /
/// Karnaugh: free users unlock it once per screen with an ad.
class _CircuitTab extends StatefulWidget {
  final TruthTable truthTable;

  const _CircuitTab({required this.truthTable});

  @override
  State<_CircuitTab> createState() => _CircuitTabState();
}

class _CircuitTabState extends State<_CircuitTab> {
  bool _adShown = false;
  bool _logged = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();

    if (!settings.isProVersion && !_adShown) {
      return _InterstitialAdGate(
        title: t.circuitTitle,
        message: t.circuitAdGate,
        onUnlocked: () => setState(() => _adShown = true),
      );
    }

    if (!_logged) {
      _logged = true;
      Analytics.instance.logEvent('circuit_viewed');
    }
    return CircuitPanel(truthTable: widget.truthTable);
  }
}

class _SimplificationTab extends StatefulWidget {
  final TruthTable truthTable;

  const _SimplificationTab({required this.truthTable});

  @override
  State<_SimplificationTab> createState() => _SimplificationTabState();
}

class _SimplificationTabState extends State<_SimplificationTab> {
  SimplificationResult? _result;
  bool _adShown = false;
  bool _ratingScheduled = false;

  @override
  void initState() {
    super.initState();
    try {
      _result = LogicSimplifier.simplifyPostfix(widget.truthTable.postfix);
      Analytics.instance.logEvent('simplification_viewed');
    } on FormatException {
      _result = null;
    }
  }

  String _lawName(AppLocalizations t, SimplificationLaw law) {
    switch (law) {
      case SimplificationLaw.conditional:
        return t.lawConditional;
      case SimplificationLaw.biconditional:
        return t.lawBiconditional;
      case SimplificationLaw.converse:
        return t.lawConverse;
      case SimplificationLaw.xorDefinition:
        return t.lawXorDefinition;
      case SimplificationLaw.nandDefinition:
        return t.lawNandDefinition;
      case SimplificationLaw.norDefinition:
        return t.lawNorDefinition;
      case SimplificationLaw.negatedConditional:
        return t.lawNegatedConditional;
      case SimplificationLaw.negatedConverse:
        return t.lawNegatedConverse;
      case SimplificationLaw.negatedBiconditional:
        return t.lawNegatedBiconditional;
      case SimplificationLaw.tautologyOperator:
        return t.lawTautologyOperator;
      case SimplificationLaw.contradictionOperator:
        return t.lawContradictionOperator;
      case SimplificationLaw.doubleNegation:
        return t.lawDoubleNegation;
      case SimplificationLaw.deMorgan:
        return t.lawDeMorgan;
      case SimplificationLaw.negationOfConstant:
        return t.lawNegationOfConstant;
      case SimplificationLaw.idempotence:
        return t.lawIdempotence;
      case SimplificationLaw.identity:
        return t.lawIdentity;
      case SimplificationLaw.domination:
        return t.lawDomination;
      case SimplificationLaw.complement:
        return t.lawComplement;
      case SimplificationLaw.absorption:
        return t.lawAbsorption;
      case SimplificationLaw.factorization:
        return t.lawFactorization;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();
    final isDark = settings.isDarkMode(context);
    final result = _result;

    if (result == null) {
      return _NormalFormInfoCard(
        icon: Icons.warning_amber_rounded,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        title: t.simplificationTitle,
        subtitle: t.equivalenceError,
        isDark: isDark,
      );
    }

    // ─── Ad gate for free users ───
    if (!settings.isProVersion && !_adShown) {
      return _InterstitialAdGate(
        title: t.simplificationTitle,
        message: t.simplificationAdGate,
        onUnlocked: () => setState(() => _adShown = true),
      );
    }

    // Success moment: only when the simplification actually reduced something.
    if (!_ratingScheduled && result.steps.isNotEmpty) {
      _ratingScheduled = true;
      scheduleMilestoneRating(context);
    }

    final monoStyle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      fontFamily: 'Courier',
      height: 1.5,
      color: Theme.of(context).colorScheme.onSurface,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ─ Header explanation ─
        _NormalFormInfoCard(
          icon: Icons.functions_rounded,
          color: Theme.of(context).colorScheme.primary,
          title: t.simplificationTitle,
          subtitle: t.simplificationDescription,
          isDark: isDark,
        ),
        const SizedBox(height: 16),

        // ─ Original expression ─
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      t.simplificationOriginal,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (result.steps.isNotEmpty)
                    Text(
                      t.simplificationStepCount(result.steps.length),
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              SelectableText(result.original, style: monoStyle),
            ],
          ),
        ),

        // ─ Already simplified notice ─
        if (result.alreadySimplified) ...[
          const SizedBox(height: 16),
          _NormalFormInfoCard(
            icon: Icons.check_circle_outline_rounded,
            color: successColor(Theme.of(context).colorScheme),
            title: t.simplificationResult,
            subtitle: t.simplificationAlreadySimple,
            isDark: isDark,
          ),
        ],

        // ─ Steps ─
        ...result.steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;
          return Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _lawName(t, step.law),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Local transformation: what was rewritten
                  Text(
                    '${step.localBefore}  →  ${step.localAfter}',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Courier',
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SelectableText(step.expression, style: monoStyle),
                ],
              ),
            ),
          );
        }),

        // ─ Final result ─
        if (!result.alreadySimplified) ...[
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: successColor(
                Theme.of(context).colorScheme,
              ).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: successColor(
                  Theme.of(context).colorScheme,
                ).withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.simplificationResult,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: successColor(Theme.of(context).colorScheme),
                  ),
                ),
                const SizedBox(height: 6),
                SelectableText(
                  result.result,
                  style: monoStyle.copyWith(fontSize: 17),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 16),

        // ─ Pro hint for free users ─
        if (!settings.isProVersion)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.star_rounded,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.normalFormsProHint,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
