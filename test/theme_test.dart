import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/widget/app_navigation_bar.dart';

void main() {
  test('custom accent drives both accessible theme schemes', () {
    const accent = Color(0xFF2563EB);
    final light = buildLightTheme(accent);
    final dark = buildDarkTheme(accent);

    expect(light.colorScheme.primary, accent);
    final foreground = light.colorScheme.onPrimary.computeLuminance();
    final background = light.colorScheme.primary.computeLuminance();
    final contrast =
        (foreground > background)
            ? (foreground + 0.05) / (background + 0.05)
            : (background + 0.05) / (foreground + 0.05);
    expect(contrast, greaterThanOrEqualTo(4.5));
    expect(light.colorScheme.brightness, Brightness.light);
    expect(dark.colorScheme.brightness, Brightness.dark);
    expect(light.cardTheme.elevation, 0);
    expect(dark.scaffoldBackgroundColor, const Color(0xFF101010));
  });

  test('default accent is the brand orange with a readable foreground', () {
    expect(kSeedColor, const Color(0xFFFF942B));
    expect(kAccentColorPresets.first, kSeedColor);
    expect(kAccentColorPresets, contains(const Color(0xFF111111)));

    final scheme = buildLightTheme(kSeedColor).colorScheme;
    expect(scheme.primary, kSeedColor);
    // White on this orange is ~2.2:1; the theme must pick black instead.
    expect(scheme.onPrimary, Colors.black);
  });

  test('dark mode keeps the exact accent unless it would vanish', () {
    final orange = buildDarkTheme(kSeedColor).colorScheme;
    expect(orange.primary, kSeedColor);
    expect(orange.onPrimary, Colors.black);

    // The near-black preset on a near-black canvas falls back to Material's
    // lighter tone instead of disappearing.
    final black = buildDarkTheme(const Color(0xFF111111)).colorScheme;
    expect(black.primary, isNot(const Color(0xFF111111)));
    expect(black.primary.computeLuminance(), greaterThan(0.2));
  });

  testWidgets('navigation switches to a rail at tablet width', (tester) async {
    late bool usesRail;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(720, 1000)),
        child: Builder(
          builder: (context) {
            usesRail = useNavigationRail(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(usesRail, isTrue);
  });
}
