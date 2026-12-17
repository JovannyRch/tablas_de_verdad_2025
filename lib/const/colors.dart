import 'package:flutter/material.dart';

// Default accent: the brand orange the app has always used, so the redesign
// keeps its identity. The near-black of the design system stays available as
// a preset in Settings.
const kSeedColor = Color(0xFFFF942B);
const kMainColorLight = Color(0xFFF5F5F5);
const kSecondaryColor = Color(0xFFE5E7EB);
const kDisableColor = Color(0xFFF3F4F6);
const kLabelColor = Color(0xFF374151);
const kLabelColorDark = Color(0xFFA1A1AA);

const kAccentColorPresets = <Color>[
  kSeedColor,
  Color(0xFF111111),
  Color(0xFF2563EB),
  Color(0xFF0F766E),
  Color(0xFF7C3AED),
  Color(0xFFBE123C),
  Color(0xFFB45309),
];

ThemeData buildLightTheme(Color seedColor) {
  final base = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.light,
  );
  final scheme = base.copyWith(
    primary: seedColor,
    onPrimary: _contrastingForeground(seedColor),
    surface: Colors.white,
    surfaceContainer: const Color(0xFFF5F5F5),
    surfaceContainerLow: const Color(0xFFF8F9FA),
    surfaceContainerHighest: const Color(0xFFE5E7EB),
    outline: const Color(0xFFD1D5DB),
    outlineVariant: const Color(0xFFE5E7EB),
  );
  return _theme(scheme);
}

ThemeData buildDarkTheme(Color seedColor) {
  const night = Color(0xFF101010);
  final base = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.dark,
  );
  // Use the exact accent in dark mode too (so the brand orange stays the brand
  // orange), unless it would vanish on the near-black canvas — e.g. the
  // near-black preset — in which case keep Material's lighter tone.
  final useSeed = _contrast(seedColor, night) >= 3;
  final scheme = base.copyWith(
    primary: useSeed ? seedColor : base.primary,
    onPrimary: useSeed ? _contrastingForeground(seedColor) : base.onPrimary,
    // Selected chips: a quiet tint of the accent instead of Material's brown.
    primaryContainer:
        useSeed
            ? Color.alphaBlend(seedColor.withValues(alpha: 0.22), night)
            : base.primaryContainer,
    surface: night,
    surfaceContainer: const Color(0xFF1A1A1A),
    surfaceContainerLow: const Color(0xFF151515),
    surfaceContainerHighest: const Color(0xFF272727),
    outline: const Color(0xFF52525B),
    outlineVariant: const Color(0xFF2F2F32),
  );
  return _theme(scheme);
}

ThemeData _theme(ColorScheme scheme) {
  final dark = scheme.brightness == Brightness.dark;
  final textTheme = Typography.material2021(
    platform: TargetPlatform.android,
  ).black.apply(
    fontFamily: 'NotoSans',
    bodyColor: dark ? Colors.white : const Color(0xFF111111),
    displayColor: dark ? Colors.white : const Color(0xFF111111),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'NotoSans',
    textTheme: textTheme,
    scaffoldBackgroundColor: scheme.surface,
    dividerColor: scheme.outlineVariant,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: scheme.onSurface,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: const TextStyle(
          fontFamily: 'NotoSans',
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        side: BorderSide(color: scheme.outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        side: WidgetStatePropertyAll(BorderSide(color: scheme.outlineVariant)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: scheme.primary,
      indicatorShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color:
              states.contains(WidgetState.selected)
                  ? scheme.onPrimary
                  : scheme.onSurfaceVariant,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => textTheme.labelSmall?.copyWith(
          color:
              states.contains(WidgetState.selected)
                  ? scheme.onSurface
                  : scheme.onSurfaceVariant,
          fontWeight:
              states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
        ),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      showDragHandle: true,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (la > lb ? la + 0.05 : lb + 0.05) / (la > lb ? lb + 0.05 : la + 0.05);
}

Color _contrastingForeground(Color background) {
  final luminance = background.computeLuminance();
  final whiteContrast = 1.05 / (luminance + 0.05);
  final blackContrast = (luminance + 0.05) / 0.05;
  return whiteContrast > blackContrast ? Colors.white : Colors.black;
}

final lightTheme = buildLightTheme(kSeedColor);
final darkTheme = buildDarkTheme(kSeedColor);

/// Semantic success green (DESIGN.md "Validation Green"): valid states,
/// tautologies, true cells. Pair it with an icon or text — never color alone.
Color successColor(ColorScheme scheme) =>
    scheme.brightness == Brightness.dark
        ? const Color(0xFF4ADE80)
        : const Color(0xFF15803D);
