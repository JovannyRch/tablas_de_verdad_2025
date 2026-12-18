#!/usr/bin/env bash
# Regenerates every Play Store screenshot and feature graphic, then puts them
# where fastlane supply looks for them:
#   fastlane/metadata/android/<locale>/images/phoneScreenshots/*.png
#   fastlane/metadata/android/<locale>/images/featureGraphic.png
# (git-ignored: they are build output, rebuilt from the app on demand).
#
#   tool/store_screenshots/build.sh            # everything
#   tool/store_screenshots/build.sh es-419     # some Play locales (compose only)
#
# Upload afterwards with: cd fastlane && fastlane screenshots
set -euo pipefail
cd "$(dirname "$0")/../.."

tool/store_screenshots/fetch_fonts.sh

langs=$(node -e '
  const {locales} = require("./tool/store_screenshots/copy.json");
  const wanted = process.argv[1] ? process.argv[1].split(",") : Object.keys(locales);
  console.log([...new Set(wanted.map((l) => locales[l][1]))].join(","));
' "${1:-}")

echo "Capturing app screens: $langs"
FLUTTER_ROOT="${FLUTTER_ROOT:-$(dirname "$(dirname "$(command -v flutter)")")}" \
SHOT_LANGS="$langs" \
  flutter test tool/store_screenshots/capture_test.dart

echo "Composing store images"
node tool/store_screenshots/compose.mjs ${1:+"$1"}

locales=$(node -e '
  const {locales} = require("./tool/store_screenshots/copy.json");
  console.log((process.argv[1] ? process.argv[1].split(",") : Object.keys(locales)).join(" "));
' "${1:-}")
for locale in $locales; do
  dir="build/store_screenshots/final/$locale/"
  images="fastlane/metadata/android/$locale/images"
  rm -rf "$images/phoneScreenshots"
  mkdir -p "$images/phoneScreenshots"
  cp "$dir"[0-9]*.png "$images/phoneScreenshots/"
  cp "$dir/featureGraphic.png" "$images/featureGraphic.png"
done
echo "Done: fastlane/metadata/android/*/images"
