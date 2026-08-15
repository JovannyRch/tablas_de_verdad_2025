# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

The primary users are students learning propositional logic, discrete mathematics, computer science, and related subjects. They use the app to understand worked solutions, practice concepts, and verify exercises or exam preparation.

## Product Purpose

Tablas de Verdad / Truth Tables helps students enter propositional-logic expressions, calculate complete truth tables, follow the resolution step by step, and classify results as tautologies, contradictions, or contingencies. Success means a learner can both verify an answer and understand how it was obtained.

## Positioning

The app combines an educational step-by-step solver with broad operator support, algebraic simplification, normal forms, Karnaugh maps, equivalence checking, argument validation, and practice modes in one mobile tool. Its value is the connection between calculation, explanation, verification, and active practice rather than calculation alone.

## Operating Context

- The primary production target is Android; iOS, web, and desktop scaffolds exist but are not current product commitments.
- The core flow starts with a custom logical-expression keypad and leads to resolution steps, the full truth table, simplification, normal forms, and a Karnaugh map.
- Supporting workflows include an expression library, calculation history, favorites, PDF export and sharing, equivalence checking, argument validation, table-to-expression exercises, quizzes, and fill-the-table practice.
- Calculations, preferences, history, and favorites are available locally. Remote analytics, crash reporting, anonymous reporting, and the expression catalog are optional at runtime; core calculation continues if those services are unavailable.

## Capabilities and Constraints

- The logic engine supports 18 operator symbols and aliases, correct precedence through infix-to-postfix conversion, nested expressions, and tautology/contradiction/contingency classification.
- Karnaugh maps use exact Quine–McCluskey minimization for two to four variables and support SOP and POS forms.
- The algebraic simplifier applies named logic laws to a fixed point while avoiding expansive distribution and limiting work to 100 steps.
- Users can choose light, dark, or system appearance; V/F or 1/0 truth values; ascending or descending minterm order; simple or advanced keypad modes; locale; and haptics.
- The free version uses banner, interstitial, and rewarded ads. Pro is a one-time in-app purchase that removes ads and unlocks unrestricted access to gated results. Free users retain limited or ad-gated access where implemented.
- The app supports Spanish, English, Portuguese, French, German, Hindi, Russian, Italian, Chinese, and Japanese.

## Brand Commitments

- Product name: **Tablas de Verdad** in Spanish and **Truth Tables** in English.
- `cal-DESIGN.md` is the approved base reference for the product's design language: clean, high-contrast, restrained, generous in spacing, and grounded in functional product UI.
- The first design iteration may use Cal's near-black primary color (`#111111`). The primary color must be user-customizable rather than permanently hard-coded to that value.
- Existing factual product copy and educational terminology must remain accurate and localized.

## Evidence on Hand

- Product and architecture record: `CONTEXTO_APP.md`.
- Approved design reference: `cal-DESIGN.md`.
- Store-listing drafts in ten languages: `PLAY_STORE_DESCRIPTIONS.md`; these are marketing drafts and must not be treated as verified proof for claims not supported by the product.
- Existing launcher, splash, and store artwork under `assets/` and `playstore/`.
- Automated tests cover the truth-table engine, simplification, Karnaugh logic and semantics, expression validation, keypad behavior, practice-table construction, notation, and rating prompts.
- No testimonials, customer logos, institutional endorsements, or independently verified outcome claims are present; future work must not fabricate them.

## Product Principles

1. Teach the reasoning, not only the final answer.
2. Make formal logic fast to enter and easy to verify.
3. Keep core calculation dependable offline and treat remote services as enhancements.
4. Support learners across languages, notation preferences, and levels of familiarity.
5. Keep monetization understandable without undermining the learning flow.

## Accessibility & Inclusion

- Preserve semantic descriptions for visual logic artifacts such as Karnaugh maps.
- Maintain readable contrast in light and dark themes and do not rely on color alone to communicate logical state.
- Preserve all ten supported locales and the bundled glyph coverage needed for their scripts.
- User-selected appearance, notation, keypad complexity, and haptic preferences are durable accessibility and usability controls.
