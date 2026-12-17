import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/widget/app_navigation_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:tablas_de_verdad_2025/api/api.dart';
import 'package:tablas_de_verdad_2025/api/supabase_expressions.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/model/list_response.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/utils/rewarded_ad_helper.dart';
import 'package:tablas_de_verdad_2025/utils/show_pro_version_dialog.dart';
import 'package:tablas_de_verdad_2025/utils/show_snackbar.dart';
import 'package:tablas_de_verdad_2025/widget/expression_card.dart';

class ExpressionLibraryScreen extends StatefulWidget {
  const ExpressionLibraryScreen({super.key});

  @override
  State<ExpressionLibraryScreen> createState() =>
      _ExpressionLibraryScreenState();
}

class Filter {
  final String label;
  final TruthTableType value;

  Filter(this.label, this.value);
}

class _ExpressionLibraryScreenState extends State<ExpressionLibraryScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<Expression> _allExpressions = []; // Todas las expresiones del JSON
  final List<Expression> _filteredExpressions = []; // Expresiones filtradas
  bool _isLoading = false;
  bool _isLoadingMore = false;
  TruthTableType? _selectedType;
  bool _onlyVideos = false;
  bool _hasUnlockedFullList = false; // Si el usuario desbloqueó viendo un ad
  late AppLocalizations t;
  late Settings _settings;
  late RewardedAdHelper _rewardedAdHelper;

  // Paginación contra Supabase (con fallback al JSON estático).
  static const int _perPage = 30;
  int _page = 1;
  bool _hasMore = true;
  // true mientras la fuente sea Supabase; pasa a false si hace fallback al JSON.
  bool _useSupabase = true;
  // Evita cascadas de carga: sólo se dispara una vez por "llegada al fondo";
  // se re-arma cuando el usuario se aleja del borde inferior.
  bool _canLoadMore = true;

  static const int FREE_EXPRESSIONS_LIMIT =
      10; // Límite para usuarios gratuitos

  @override
  void initState() {
    super.initState();
    _rewardedAdHelper = RewardedAdHelper();
    _scrollController.addListener(_onScroll);
    _loadInitial();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _rewardedAdHelper.dispose();
    super.dispose();
  }

  bool get _isGated => !_settings.isProVersion && !_hasUnlockedFullList;

  void _onScroll() {
    final pos = _scrollController.position;
    final atBottom = pos.pixels >= pos.maxScrollExtent - 400;
    // Re-armar cuando el usuario se aleja del borde inferior.
    if (!atBottom) {
      _canLoadMore = true;
      return;
    }
    // Sólo paginamos contra Supabase, desbloqueado, y una vez por llegada.
    if (!_useSupabase ||
        _isGated ||
        !_hasMore ||
        _isLoadingMore ||
        !_canLoadMore) {
      return;
    }
    _canLoadMore = false; // se rearmará al alejarse del fondo
    _loadMore();
  }

  /// Carga inicial (o recarga tras cambiar filtros). Intenta Supabase y, si no
  /// responde en la primera página, cae al JSON estático actual.
  Future<void> _loadInitial() async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
      _page = 1;
      _hasMore = true;
      _allExpressions.clear();
      _filteredExpressions.clear();
    });

    if (_useSupabase) {
      final ListResponse? response = await SupabaseExpressions.getPopular(
        page: 1,
        perPage: _perPage,
        type: type,
        videos: _onlyVideos,
      );

      final data = response?.data;
      // Un resultado vacío SIN filtros casi seguro es un fallo transitorio
      // (la librería nunca está vacía): mejor caer al JSON estático que mostrar
      // "No expressions found". Con filtros, un vacío sí puede ser legítimo.
      final noFilters = type.isEmpty && !_onlyVideos;
      final usable = data != null && !(data.isEmpty && noFilters);

      if (usable) {
        if (!mounted) return;
        setState(() {
          _filteredExpressions.addAll(data);
          _hasMore = data.length >= _perPage;
          _page = 2;
          _isLoading = false;
        });
        return;
      }
      // Supabase no respondió (o vacío sospechoso): usar el comportamiento actual.
      _useSupabase = false;
    }

    await _loadStaticFallback();
  }

  /// Comportamiento original: traer todo el JSON estático y filtrar en cliente.
  Future<void> _loadStaticFallback() async {
    try {
      final ListResponse response = await Api.getListExpressions(1, '');
      if (!mounted) return;
      setState(() {
        if (response.data != null) {
          _allExpressions
            ..clear()
            ..addAll(response.data!);
          _applyFilters();
        }
        _hasMore = false; // el JSON estático se carga completo de una vez
        _isLoading = false;
      });
    } catch (e) {
      print('Error fetching expressions: $e');
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  /// Siguiente página de populares desde Supabase (scroll infinito).
  Future<void> _loadMore() async {
    setState(() => _isLoadingMore = true);
    final ListResponse? response = await SupabaseExpressions.getPopular(
      page: _page,
      perPage: _perPage,
      type: type,
      videos: _onlyVideos,
    );
    if (!mounted) return;
    setState(() {
      if (response?.data != null && response!.data!.isNotEmpty) {
        _filteredExpressions.addAll(response.data!);
        _hasMore = response.data!.length >= _perPage;
        _page++;
      } else {
        _hasMore = false;
      }
      _isLoadingMore = false;
    });
  }

  void _applyFilters() {
    _filteredExpressions.clear();

    List<Expression> filtered = List.from(_allExpressions);

    // Filtrar por tipo si está seleccionado
    if (_selectedType != null) {
      String typeStr = type;
      filtered = filtered.where((expr) => expr.type == typeStr).toList();
    }

    // Filtrar por videos si está activado
    if (_onlyVideos) {
      filtered =
          filtered
              .where(
                (expr) =>
                    expr.youtubeUrl != null && expr.youtubeUrl!.isNotEmpty,
              )
              .toList();
    }

    _filteredExpressions.addAll(filtered);
  }

  void _onFilterSelected(TruthTableType selectedType) {
    setState(() {
      _selectedType = (_selectedType == selectedType) ? null : selectedType;
    });
    if (_useSupabase) {
      _loadInitial(); // refiltra en servidor por popularidad
    } else {
      setState(_applyFilters);
    }
  }

  void _onVideosToggled() {
    setState(() => _onlyVideos = !_onlyVideos);
    if (_useSupabase) {
      _loadInitial();
    } else {
      setState(_applyFilters);
    }
  }

  @override
  Widget build(BuildContext context) {
    t = AppLocalizations.of(context)!;
    _settings = context.watch<Settings>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(t.expressionLibrary),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      bottomNavigationBar:
          useNavigationRail(context)
              ? null
              : const AppNavigationBar(selectedIndex: 1),
      body: Row(
        children: [
          if (useNavigationRail(context))
            const AppNavigationRail(selectedIndex: 1),
          Expanded(
            child: Column(
              children: [
                _buildHeader(isDark),
                Expanded(child: _buildExpressionList()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _buildFilterChip(
                  t.contingency,
                  TruthTableType.contingency,
                  Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  t.tautology,
                  TruthTableType.tautology,
                  successColor(Theme.of(context).colorScheme),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  t.contradiction,
                  TruthTableType.contradiction,
                  Theme.of(context).colorScheme.error,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  t.only_tutorials,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                Switch.adaptive(
                  value: _onlyVideos,
                  activeThumbColor: Theme.of(context).colorScheme.primary,
                  onChanged: (_) => _onVideosToggled(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, TruthTableType value, Color color) {
    final bool isSelected = _selectedType == value;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => _onFilterSelected(value),
      selectedColor: color.withValues(alpha: 0.2),
      checkmarkColor: color,
      labelStyle: TextStyle(
        color:
            isSelected
                ? color
                : (isDark
                    ? Colors.white60
                    : Colors.black.withValues(alpha: 0.6)),
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        fontSize: 13,
      ),
      backgroundColor:
          isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color:
              isSelected ? color : (isDark ? Colors.white10 : Colors.black12),
        ),
      ),
    );
  }

  Widget _buildExpressionList() {
    if (_isLoading && _filteredExpressions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_filteredExpressions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              'No expressions found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    final bool shouldLimit = _isGated;
    final int itemCount =
        shouldLimit
            ? FREE_EXPRESSIONS_LIMIT.clamp(0, _filteredExpressions.length)
            : _filteredExpressions.length;

    final bool hasMoreExpressions =
        _filteredExpressions.length > FREE_EXPRESSIONS_LIMIT;
    final bool showUnlockButton = shouldLimit && hasMoreExpressions;
    // Loader de scroll infinito (sólo desbloqueado y paginando contra Supabase).
    final bool showLoader =
        !shouldLimit && _useSupabase && (_hasMore || _isLoadingMore);
    final int trailing = (showUnlockButton ? 1 : 0) + (showLoader ? 1 : 0);

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: itemCount + trailing,
      itemBuilder: (context, index) {
        if (showUnlockButton && index == itemCount) {
          return _buildUnlockCard();
        }
        if (showLoader && index == itemCount) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final expression = _filteredExpressions[index];
        return ExpressionCard(
          expression: expression,
          showAds: (index != 0 && index % 4 == 0),
        );
      },
    );
  }

  Widget _buildUnlockCard() {
    final remainingCount = _filteredExpressions.length - FREE_EXPRESSIONS_LIMIT;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.lock_open_outlined, size: 36, color: scheme.primary),
            const SizedBox(height: 16),
            Text(
              t.unlockLibraryTitle,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              t.expressionsRemaining(remainingCount),
              style: TextStyle(color: scheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _unlockWithAd,
                icon: const Icon(Icons.play_circle_outline),
                label: Text(t.watchVideoFree),
              ),
            ),
            TextButton.icon(
              onPressed: _showProDialog,
              icon: const Icon(Icons.diamond_outlined),
              label: Text(t.upgradePro),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _unlockWithAd() async {
    if (kDebugMode) {
      print('🔓 Iniciando proceso de desbloqueo con ad...');
    }

    final success = await _rewardedAdHelper.showRewardedAd();

    if (kDebugMode) {
      print('🎯 Resultado del rewarded ad: $success');
    }

    if (success) {
      // Dar un pequeño delay para asegurar que el ad se cerró completamente
      await Future.delayed(const Duration(milliseconds: 300));

      if (mounted) {
        setState(() {
          _hasUnlockedFullList = true;
        });

        if (kDebugMode) {
          print(
            '✅ Lista desbloqueada. Total expresiones: ${_filteredExpressions.length}',
          );
        }

        showSnackBarMessage(context, t.libraryUnlocked);

        // Scroll hacia abajo para mostrar las nuevas expresiones
        Future.delayed(const Duration(milliseconds: 500), () {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
            );
          }
        });
      }
    } else {
      if (kDebugMode) {
        print('❌ No se pudo mostrar el rewarded ad');
      }
      if (mounted) {
        showSnackBarMessage(context, t.adNotAvailable);
      }
    }
  }

  Future<void> _showProDialog() async {
    await showProVersionDialog(context, _settings, t);
  }

  String get type {
    switch (_selectedType) {
      case TruthTableType.contingency:
        return "CONTINGENCY";
      case TruthTableType.tautology:
        return "TAUTOLOGY";
      case TruthTableType.contradiction:
        return "CONTRADICTION";
      default:
        return '';
    }
  }
}
