import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The Play listing lives in fastlane/metadata/android/<locale>/ and is
/// uploaded by `fastlane listing`. Play rejects the whole upload if any
/// field is too long, so check the limits here, where CI runs.
void main() {
  final root = Directory('fastlane/metadata/android');
  final locales =
      root.existsSync()
          ? (root.listSync().whereType<Directory>().toList()
            ..sort((a, b) => a.path.compareTo(b.path)))
          : <Directory>[];

  String read(Directory locale, String name) =>
      File('${locale.path}/$name').readAsStringSync().trim();

  // Play counts characters, not bytes.
  int length(String text) => text.runes.length;

  test('every app language has a listing', () {
    final names = locales.map((d) => d.path.split('/').last).toSet();
    for (final lang in [
      'es',
      'en',
      'pt',
      'de',
      'fr',
      'it',
      'ja',
      'ru',
      'zh',
      'hi',
    ]) {
      expect(
        names.any((n) => n.split('-').first == lang),
        isTrue,
        reason: 'missing listing for $lang',
      );
    }
  });

  for (final locale in locales) {
    final name = locale.path.split('/').last;
    test('$name fits Play limits', () {
      expect(length(read(locale, 'title.txt')), inInclusiveRange(1, 30));
      expect(
        length(read(locale, 'short_description.txt')),
        inInclusiveRange(1, 80),
      );
      expect(
        length(read(locale, 'full_description.txt')),
        inInclusiveRange(1, 4000),
      );
      final changelogs = Directory('${locale.path}/changelogs');
      if (changelogs.existsSync()) {
        for (final file in changelogs.listSync().whereType<File>()) {
          expect(
            length(file.readAsStringSync().trim()),
            lessThanOrEqualTo(500),
            reason: file.path,
          );
        }
      }
    });
  }

  test('release notes exist for the current versionCode', () {
    final version =
        RegExp(
          r'^version: .*\+(\d+)$',
          multiLine: true,
        ).firstMatch(File('pubspec.yaml').readAsStringSync())!.group(1)!;
    for (final locale in locales) {
      expect(
        File('${locale.path}/changelogs/$version.txt').existsSync(),
        isTrue,
        reason: '${locale.path} has no notes for versionCode $version',
      );
    }
  });
}
