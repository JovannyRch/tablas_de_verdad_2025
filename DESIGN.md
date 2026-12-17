---
name: Tablas de Verdad
description: A compact guided instrument for learning and verifying propositional logic.
colors:
  primary: "#FF942B"
  canvas: "#FFFFFF"
  surface-soft: "#F8F9FA"
  surface: "#F5F5F5"
  surface-strong: "#E5E7EB"
  outline: "#D1D5DB"
  ink: "#111111"
  muted-ink: "#374151"
  success: "#15803D"
  dark-canvas: "#101010"
  dark-surface-soft: "#151515"
  dark-surface: "#1A1A1A"
  dark-surface-strong: "#272727"
  dark-outline: "#52525B"
typography:
  display:
    fontFamily: "DejaVu Sans, sans-serif"
    fontSize: "42sp"
    fontWeight: 500
    lineHeight: 1.15
  title:
    fontFamily: "Noto Sans, sans-serif"
    fontSize: "22sp"
    fontWeight: 700
    lineHeight: 1.27
    letterSpacing: "-0.4sp"
  body:
    fontFamily: "Noto Sans, sans-serif"
    fontSize: "14sp"
    fontWeight: 400
    lineHeight: 1.43
  label:
    fontFamily: "Noto Sans, sans-serif"
    fontSize: "12sp"
    fontWeight: 500
    lineHeight: 1.33
  logic-key:
    fontFamily: "DejaVu Sans, sans-serif"
    fontSize: "20sp"
    fontWeight: 600
    lineHeight: 1.2
rounded:
  sm: "8dp"
  control: "10dp"
  surface: "12dp"
  overlay: "16dp"
spacing:
  xxs: "4dp"
  xs: "8dp"
  sm: "12dp"
  md: "16dp"
  lg: "24dp"
  xl: "32dp"
  touch: "48dp"
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.canvas}"
    typography: "{typography.label}"
    rounded: "{rounded.control}"
    height: "52dp"
  button-outlined:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
    height: "48dp"
  field:
    backgroundColor: "{colors.surface-soft}"
    textColor: "{colors.ink}"
    typography: "{typography.body}"
    rounded: "{rounded.surface}"
    padding: "16dp"
  card:
    backgroundColor: "{colors.surface-soft}"
    textColor: "{colors.ink}"
    rounded: "{rounded.surface}"
    padding: "16dp"
  keypad-key:
    backgroundColor: "{colors.surface-strong}"
    textColor: "{colors.ink}"
    typography: "{typography.logic-key}"
    rounded: "{rounded.surface}"
    height: "64dp"
  navigation:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    height: "72dp"
  accent-swatch:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.canvas}"
    rounded: "{rounded.control}"
    size: "48dp"
  ad-frame:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.muted-ink}"
    rounded: "{rounded.sm}"
    height: "50dp"
---

# Design System: Tablas de Verdad

## Overview

**Creative North Star: "The Compact Guided Instrument"**

Tablas de Verdad translates the restraint of Cal-inspired product UI into an Android-first Material 3 learning tool. It is a quiet, precise workbench: white or near-black canvas, neutral flat surfaces, fine outlines, compact spacing, and one accent that communicates state and action without decorating the screen.

The interface makes formal notation approachable by showing the anatomy of the task in order: a recent or random expression, a large editable expression, live validity, a Simple/Advanced disclosure, grouped variable/operator/editing controls, and one full-width calculation action. The same grammar extends to results, practice, library, settings, Pro, and ad states.

**Key Characteristics:**

- Restrained Material 3 structure with neutral tonal layers and minimal elevation.
- A beginner-first instrument that pairs unfamiliar logic glyphs with localized names.
- User-selected accent color with automatically chosen high-contrast foregrounds.
- Light, dark, compact, expanded, localized, and large-text behavior designed as the same system.
- Code-native logic visuals and Material icons; no decorative raster assets are required for product UI.

## Colors

The palette is neutral and role-driven. The default primary is the brand orange `#FF942B` (the accent the app used before the redesign, kept so the change isn't jarring; its foreground resolves to black), with near-black as the first alternative preset, but `primary` is a runtime role: the user may choose a preset or enter a custom six-digit color, and the app derives light and dark Material schemes from that choice.

### Primary

- **Instrument Accent:** The scarce color for primary actions, selected states, active navigation indicators, focus outlines, setting icons, and premium markers. Its foreground is computed as black or white for the stronger contrast rather than fixed to one color.

### Tertiary

- **Validation Green:** Reserved for a valid expression and its confirmation icon. Invalid expressions use the Material error role; incomplete expressions remain neutral, so validity never depends on color alone.

### Neutral

- **Clear Canvas:** The light scaffold, app bar, unselected operand keys, and ad frame.
- **Quiet Surface:** The palest light container for cards, fields, and keypad beds.
- **Control Gray:** The standard neutral control layer for editing actions and settings icon tiles.
- **Operator Gray:** The strongest light tonal layer for operator keys and emphasized neutral regions.
- **Hairline:** Fine borders and dividers separate surfaces without shadow.
- **Logic Ink:** Primary text and symbols on light surfaces.
- **Muted Ink:** Secondary labels, incomplete validation, and supporting copy.
- **Night Canvas / Night Surfaces:** Dedicated near-black and charcoal roles preserve the same hierarchy in dark mode rather than inverting the light palette.

### Named Rules

**The One Accent Rule.** A screen gets one user-selected accent; do not introduce a second decorative brand color.

**The Semantic State Rule.** Pair validation color with an icon and localized text, and keep incomplete states neutral.

## Typography

**Display Font:** DejaVu Sans (with sans-serif fallback)  
**Body Font:** Noto Sans (with Android sans-serif fallback)  
**Logic Font:** DejaVu Sans for expressions, variables, operators, and truth-table glyphs

**Character:** Noto Sans keeps the ten supported locales calm and legible within the Material type scale. DejaVu Sans is the technical voice: its broad logical-symbol coverage makes equations look coherent without turning the interface into a code editor.

### Hierarchy

- **Display:** Large, medium-weight logic expressions; the calculator editor is the clearest use.
- **Title:** Bold screen identity and app-bar context, with slightly tightened tracking.
- **Body:** Instructions, validation, settings values, explanations, and ordinary content.
- **Label:** Navigation, segmented controls, button text, metadata, and compact supporting copy.
- **Logic Key:** Semibold variables and operators, with smaller Noto Sans localized names below unfamiliar symbols.

### Named Rules

**The Two Voices Rule.** Use DejaVu Sans only where glyph coverage and mathematical continuity matter; use Noto Sans for every explanatory or navigational word.

**The Glyph Plus Meaning Rule.** Beginner-facing operator controls show the symbol and its localized name together; advanced density is disclosed, not imposed.

## Layout

The spatial rhythm is built from 4dp increments, with 8dp gaps inside dense instruments and 12–16dp padding around controls and surfaces. Interactive controls are at least 48×48dp; filled primary actions are 52dp high. Content on the calculator is centered and capped at 760dp so the instrument remains readable on wide devices.

At widths below 720dp, four top-level destinations use a 72dp bottom navigation bar with labels shown only for the selected destination. The bar grows with the system text scale. At 720dp and above, the same destinations move to a navigation rail with all labels visible. Secondary destinations remain in the More bottom sheet.

The calculator keeps the expression and validation above an expanding keypad bed. Simple mode exposes a horizontal variable strip, a labeled 3-column operator grid, a dedicated editing rail, and the full-width Calculate action. Advanced mode separates variables and operators into a segmented view and uses a denser 4-column grid. Key heights fit available space within a 64–144dp range; horizontal strips and lists scroll rather than shrinking targets below their usable size.

Large text follows Flutter's scalable text roles. Labels wrap where the component permits it, navigation reserves additional height, settings remain vertically scrollable, and long expressions stay in the editable field instead of forcing the entire surface wider.

## Elevation & Depth

The system is flat by default. App bars, cards, fields, navigation, keypad regions, and dialogs remove surface tint and avoid decorative shadows. Depth comes from Material tonal roles, 1dp neutral outlines, clipping, and clear containment; overlays use shape and modality rather than a floating-card collage.

**The Flat Workbench Rule.** Resting product surfaces use zero elevation. Reach for a tonal step or hairline before adding a shadow.

## Shapes

Corners are gently rounded and functional: 8dp for compact indicators and frames, 10dp for buttons and selectable controls, 12dp for fields, cards, keypad keys, and content containers, and 16dp for dialogs, bottom sheets, and the calculator's keypad bed. Borders are thin neutral strokes; selected accent swatches alone increase their stroke to 3dp for a non-color selection cue.

**The 8–16 Rule.** Product UI stays within the implemented 8–16dp radius family; avoid pills, sharp rectangles, and oversized blobs unless a native Material component requires a different silhouette.

## Components

### Buttons

- **Primary:** A full-width filled Material button, 52dp high with a 10dp radius, bold label, leading icon where useful, and the current accent role.
- **Outlined:** Neutral canvas, 1dp outline, 10dp radius, and a minimum 48dp target for secondary actions and compact icon controls.
- **State:** Material ink and focus behavior provide feedback; keypad haptics distinguish selection, editing, and evaluation when the user enables them.

### Cards / Containers

- **Style:** Pale tonal fill, 12dp corners, 1dp outline, zero elevation, and 16dp internal padding where content is list-like.
- **Grouping:** Dividers may separate settings rows inside one clipped card. Do not stack multiple floating cards merely to create hierarchy.

### Inputs / Fields

- **Standard fields:** Filled low surface, 12dp radius, 16dp horizontal/vertical padding, neutral outline, and a 1.5dp accent focus outline.
- **Expression editor:** Deliberately borderless and transparent so the 42sp logical expression is the dominant object.
- **Validation:** A live semantic region pairs status icon, localized message, and semantic color for empty, incomplete, valid, and invalid states.

### Segmented Controls

- **Style:** 48dp minimum height, 10dp corners, fine outline, and a restrained accent-tinted selected segment.
- **Use:** Simple/Advanced is progressive disclosure. Simple remains the default; advanced symbols are available without crowding the beginner instrument.

### Navigation

- **Compact:** Four destinations in a bottom bar; only the selected label is visible. The selected icon sits on an 8dp accent indicator.
- **Expanded:** The same information architecture becomes a labeled rail at 720dp.
- **More:** Less-frequent tools and settings live in a safe-area modal bottom sheet rather than increasing top-level density.

### Logic Keypad

- **Operands:** Clear canvas keys with DejaVu Sans symbols.
- **Operators:** Stronger tonal keys with large symbols and small localized names; long-press opens operator theory where available.
- **Editing:** A separate neutral rail for case, backspace, and clear actions.
- **Accessibility:** Keys expose localized button semantics and tooltips; premium state is included in the spoken label and also marked visually.

### Accent Picker

- **Style:** 48dp square swatches with 10dp corners. Selection uses a 3dp outline and a contrast-aware checkmark, not color alone.
- **Behavior:** Presets and validated custom `RRGGBB` input update both light and dark Material schemes and persist with settings.

### Ad Frame

- **Style:** A 50dp-high, 8dp-rounded outlined frame at the bottom of the calculator content.
- **Behavior:** The frame remains reserved whether an ad is loading, unavailable, hidden for Pro, or displayed, preventing layout shift during the learning flow.

### Code-Native Visuals

Karnaugh maps, truth tables, logical diagrams, and notation remain Flutter-rendered and semantic. Reuse Material icons and bundled fonts; do not replace interactive or data-driven logic artifacts with raster screenshots.

## Do's and Don'ts

### Do:

- **Do** compose screens from Material color roles so custom accents and dark mode remain coherent.
- **Do** preserve 48dp minimum targets, system Back, safe-area insets, semantic labels, and live validation.
- **Do** pair unfamiliar logical symbols with localized language in beginner contexts.
- **Do** switch bottom navigation to a labeled rail at 720dp and cap dense work surfaces where implemented.
- **Do** keep Simple mode first and reveal Advanced notation through explicit segmented controls.
- **Do** reserve stable space for ad states so monetization does not move the learning instrument.

### Don't:

- **Don't** add gradients, glass, arbitrary shadows, floating-card collages, or the legacy orange theme.
- **Don't** hard-code one permanent accent or assume white text is readable on every user-selected color.
- **Don't** use color alone for validity, selection, premium state, or destructive actions.
- **Don't** shrink touch targets or logic labels to force more operators onto a phone screen.
- **Don't** keep the phone bottom bar unchanged on tablet widths or show every phone label at once.
- **Don't** turn Simple mode into a dense scientific-calculator wall.
- **Don't** rasterize code-native logic visuals or introduce build imagery when Material icons and Flutter drawing already express the content.
