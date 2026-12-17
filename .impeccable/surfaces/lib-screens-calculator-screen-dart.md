---
version: 1
slug: "lib-screens-calculator-screen-dart"
primary_target: "lib/screens/calculator_screen.dart"
related_targets: ["lib/widget/keypad.dart","lib/widget/drawer.dart","lib/screens/truth_table_result_screen.dart","lib/screens/settings_screen.dart","lib/screens/onboarding_screen.dart","lib/main.dart"]
---

# App refresh

- **Scope / mode:** Full Android app refresh in Operate mode, led by the calculator and extended through navigation, results, learning, settings, Pro, and ad states.
- **Audience / job:** Beginner students should understand notation, build a valid expression, calculate it, and move into an understandable solution without confronting advanced complexity first.
- **Chosen direction:** Compact guided instrument. Approved comp: `.impeccable/mocks/calculator-c-compact-instrument.png`. Cal.com-inspired restraint translated to Material 3: white/near-black, neutral surfaces, fine outlines, minimal elevation, and one customizable accessible accent.
- **Memorable moment:** A random example remains visually anchored while the coherent keypad turns it into a valid expression and the same notation carries into the solution.
- **Constraints:** Preserve current behavior, ten locales, light/dark themes, offline calculation, Pro/ad rules, semantic labels, 48dp targets, system Back, and edge-to-edge insets. Beginner/simple mode is default; advanced notation is progressively disclosed.
- **Composition:** Compact app bar; recent-example strip; dominant expression editor; live validation; Basic/Advanced selector; bottom keypad instrument with grouped variables/operators/editing; integrated Calcular action; stable ad slot; four top-level destinations on compact widths and navigation rail on expanded widths.
- **Component grammar:** 8–12dp corners, thin neutral outlines, flat/tonal surfaces, no gradients, restrained tonal elevation, Material role tokens, Noto Sans type roles, large equation typography, labels paired with unfamiliar operator symbols.
- **Implementation inventory:** App bar/navigation/keypad/editor/actions use semantic Flutter Material components; logical diagrams remain code-native; existing Material icons are reused; all text stays semantic/localized; no raster build assets are required from the comp.
- **States:** Random example, empty, incomplete, valid, invalid, calculation transition, long expressions, ten-variable tables, offline remote content, free/rewarded/Pro, purchase loading/error, unavailable ad, dark theme, large text, and tablet widths.
- **Anti-goals:** No orange legacy *theme* (cream surfaces, scattered oranges) — the brand orange `#FF942B` survives only as the default accent (decided Dec 2026) — no gradients, glass, floating-card collage, gamification, hidden gestures, dense advanced keypad by default, fabricated claims, or layout shifts caused by ads.
