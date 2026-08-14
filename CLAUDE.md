# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A Flutter (Dart 3.7) Android app that computes and visualizes truth tables for propositional logic expressions. Audience: logic / CS students. 10 languages. Free tier (ad-supported) + one-time Pro IAP.

**`CONTEXTO_APP.md` is the authoritative deep reference** — operator tables, every screen, monetization, Firebase event names, full test inventory. Read it before any substantial change; this file covers only commands and the load-bearing architecture. The repo also carries several Spanish working docs (`MEJORAS_PENDIENTES.md` backlog, `ESTRATEGIA_MONETIZACION.md`, `AGREGAR_IDIOMA.md` step-by-step for a new language, `SOLUCIONES_PRODUCCION.md`, `BACKEND_REACTIVACION.md`, `PROPUESTA_PRACTICA.md`). All of them, `CONTEXTO_APP.md` included, lag the code in places — trust `pubspec.yaml`, `flutter test`, and the source over any doc. (`BACKEND_REACTIVACION.md` in particular still describes the backend as disabled; it isn't.)

## Commands

```bash
flutter run                 # Run on a connected device/emulator
flutter test                # Full suite — 149 tests across 8 files in test/
flutter test test/truth_table_test.dart        # Single file
flutter test --name "tautology"                 # Tests matching a name
flutter analyze             # Must stay at 0 warnings / 0 errors
./regenerate_l10n.sh        # Regenerate l10n after editing any lib/l10n/app_*.arb
flutter build appbundle     # Release bundle → build/app/outputs/bundle/release/
```

`flutter analyze` currently reports ~84 **info**-level lints (deprecated Material APIs, `avoid_print`, one `depend_on_referenced_packages` for `http`, which is used in `lib/api/api.dart` but is only a transitive dependency). Those are pre-existing and tolerated; what must not regress is warnings and errors. CI (`.github/workflows/ci.yml`, Flutter 3.41.8, on push/PR to `main`) runs `flutter analyze --no-fatal-infos` then `flutter test`.

`commands.sh` and `run_emulator.sh` are interactive `gum`-based wrappers for run/build; `commands.sh` also bumps the version in `pubspec.yaml` (build number is derived as `major*10000 + minor*1000 + patch`).

### No build flavors
There is a single build — package `com.jovannyrch.tablasdeverdad`, no `productFlavors` in `android/app/build.gradle.kts`, and no `--flavor` / `--dart-define=FLAVOR` anywhere. Don't reintroduce flavor flags; the app is localized at runtime via the in-app locale picker, not by build variant.

## Localization workflow

- Template ARB is **`lib/l10n/app_es.arb`** (Spanish), not English — config in `l10n.yaml`.
- `lib/l10n/app_localizations*.dart` are **generated**. Never edit them by hand. Edit the `.arb` files, then run `./regenerate_l10n.sh`.
- Access strings via `AppLocalizations.of(context)`.
- Exception: the `TruthTable` parser's error messages are NOT in the ARB system. They live as private localized constants inside `lib/class/truth_table.dart` (all 10 languages + English fallback). Add new parser errors there, keyed by locale.

## Architecture

State management is **Provider** with a single `Settings extends ChangeNotifier` (`lib/model/settings_model.dart`), provided at the root in `main.dart` and read via `context.watch<Settings>()`. It holds locale, theme, `truthFormat`, `mintermOrder`, `keypadMode`, haptics, and `isProVersion`, persisted to `SharedPreferences`.

### Logic engines (`lib/class/` + `lib/utils/`) — the core of the app
These are pure Dart, heavily tested, and where correctness matters most:
- `truth_table.dart` — `TruthTable`: Shunting-Yard infix→postfix + stack evaluation over 18 operators; produces steps, columns, final table, and tautology/contradiction/contingency classification. Also holds the i18n parser-error constants.
- `karnaugh_map.dart` — `KarnaughSolver`: exact Quine–McCluskey for 2–4 vars, SOP & POS, wrap-around groups.
- `logic_simplifier.dart` — `LogicSimplifier`: AST-based algebraic simplification, 20 named laws, fixed-point to ≤100 steps, guaranteed to terminate (no expansive distribution).
- `utils/equivalence_checker.dart`, `utils/expression_validator.dart` (real-time validity without building the full table), `utils/fill_table_builder.dart` (the "complete the table" puzzle), `utils/normal_form_converter.dart` (CNF/DNF), `utils/minterm_input.dart` (Σm-list parsing).
- `utils/boolean_notation.dart` — `normalizeBooleanNotation()` rewrites boolean-algebra input (`A·B+C'`) into the canonical operators (`A∧B∨¬C`) before anything parses it: `+`→`∨`, `·`/`∙`/`⋅`/`*`→`∧`, and postfix `'`→ prefix `¬` bound to the operand or group it follows. **Called by both `TruthTable.formatInput()` and `ExpressionValidator.validate()` on purpose** — the alias set must not drift between what validates green in real time and what actually evaluates. The parser itself never sees these characters; `Operators.OR3`/`AND3`/`NOT4` exist only so the keypad can label and explain the keys.

When changing any engine, run its test file and `truth_table_test.dart` — the suite is the spec.

### Calculator → result flow
`utils/go_to_solution.dart::goToResult()` is the single funnel from any screen into the result screen: it constructs `TruthTable`, calls `makeAll()` (parse → validate → build, including the variable cap that keeps pathological input from freezing the UI), shows the parser error via snackbar on failure, fires the Supabase library registration, then maps steps into `TruthTableStep`s and pushes `TruthTableResultScreen`. New entry points into results should call it rather than building a `TruthTable` themselves.

### Pro gating & ad pacing
Three separate free-tier limits, all keyed off `Settings.isProVersion` and all bypassed when it's true:

- **Result tabs** — `truth_table_result_screen.dart` has 5 tabs: Steps and Full Table are free; **Simplification, Normal Forms, and Karnaugh** sit behind `_InterstitialAdGate` (watch an ad to unlock). New premium features should follow this gate pattern.
- **Premium operators** — the 10 operators in `kPremiumOperators` (`const/calculator.dart`, the single source of truth, consumed by both `widget/keypad.dart` and `calculator_screen.dart::_containsPremiumOperators()`) get `Settings.maxDailyPremiumUses` = 3 free uses per day (`hasFreePremmiumUsesRemaining()` / `consumeFreePremiumUse()`, reset by date string in `SharedPreferences`); past that, `calculator_screen.dart::_showPremiumOperatorDialog()` offers rewarded ad or Pro.
- **Interstitial pacing** — `shouldShowInterstitialAd()` fires every `adFrequency` (5) operations *and* honors a 60s anti-stacking cooldown (`canShowFullscreenAd()` / `markFullscreenAdShown()`). Ads show after returning from results, not before. Any new fullscreen ad should go through these two methods rather than calling `ads` directly.

### Learning-mode screens
Beyond the calculator, several screens are thin UIs over the engines above and are registered as named routes: `practice_mode_screen`, `quiz_screen`, `fill_table_screen`, `equivalence_screen`, `argument_validator_screen`, `table_to_expression_screen`, plus `expression_library_screen` / `video_screen` for the shared catalog. Feature logic belongs in the engine/util, not the screen.

`table_to_expression_screen` runs the calculator backwards — the user marks which rows output 1 (or types `Σm(0,1,4,5)`) and gets the minimal SOP/POS. It needs no new engine: `KarnaughSolver.solve()` takes `{variables, minterms, form}`, not a `TruthTable`. Currently **free**, unlike the Pro-gated Karnaugh tab in the result screen; revisit if that undercuts Pro.

### Remote data: Supabase + static JSON
Both remote backends are **optional at runtime** — every call path degrades to local behavior instead of throwing.

- `main.dart::_initSupabase()` mirrors `_initFirebase()`: swallows init failure, and only on success sets `SupabaseService.ready = true`. Everything else reaches Supabase through `SupabaseService.clientOrNull`, which returns `null` when unavailable — never call `Supabase.instance.client` directly outside that accessor.
- `api/supabase_expressions.dart` — `tv_expressions` table + `tv_register_expression` RPC. `register()` is fire-and-forget (every evaluated expression bumps a popularity counter); `getPopular()` returns `null` on any failure, which is the caller's signal to fall back.
- `api/api.dart` + `const/backend_config.dart` — the fallback source, a static JSON catalog on Vercel (`STATIC_JSON_URL`). The Heroku `BACKEND_URL`/`API_BASE_URL` constants are legacy and the server is down; only `postExpression` still points at them. `expression_library_screen.dart` shows the intended chain: try `SupabaseExpressions.getPopular()`, fall back to `Api.getListExpressions()`.
- `utils/analytics.dart` is a dual sink: `_fa()` to Firebase Analytics, `_sb()` mirroring the same event into the Supabase `tv_events` table with an anonymous per-install UUID (`tv_device_id` in prefs), plus `stat_*` counters in `SharedPreferences` for the local stats screen. Emit through `Analytics.instance`, never the SDKs directly.
- `SUPABASE_URL` / `SUPABASE_ANON_KEY` live in `const/const.dart` (publishable key, safe client-side).

### Other structural notes
- **Routing**: named routes in `const/routes.dart`, declared in `main.dart`. Deep links (`app_links`) inject an `expression` query param into the calculator route and take priority over normal route args (see `_extractExpression` in `main.dart`), handled both on cold start and via `uriLinkStream`.
- **Persistence**: SQLite (`db/database.dart`) for history + favorites (two trivial tables); `SharedPreferences` for everything else.
- **Ads / IAP**: `const/const.dart` holds AdMob unit IDs and the `IS_TESTING` flag (`false` = real production ads — be deliberate before flipping it). IAP product is `pro_version` via `service/purchase_service.dart`.
- **PDF export**: `utils/generate_pdf.dart` bundles NotoSans + DejaVuSans for non-Latin scripts; check glyph coverage when touching it (see `SOLUCIONES_PRODUCCION.md` on Hindi).

### Stray file
`lib/utils/minimizationComparator.ts` is a TypeScript file in a Dart tree (reference/scratch). It is not part of the build.
