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
