/// The website is written from the app, so what it says stays true. These
/// fail when the two drift apart.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../website/src/build.dart' as site;

String _read(String path) => File(path).readAsStringSync();

void main() {
  test('the pages match the app', () {
    const fix = 'The app has changed. Run: dart run website/src/build.dart';
    final pages = {
      'exercises': site.exercisesPage(),
      'foods': site.foodsPage(),
      'privacy': site.privacyPage(_read('PRIVACY.md')),
      'index': site.homePage(_read('website/index.html')),
    };
    pages.forEach((name, html) {
      expect(_read('website/$name.html') == html, isTrue, reason: fix);
    });
  });

  test('everything the pages ask for is there', () {
    final pages = Directory(
      'website',
    ).listSync().whereType<File>().where((f) => f.path.endsWith('.html'));
    expect(pages, hasLength(5));
    final links = RegExp(r'(?:src|href)="([^"]+)"');
    for (final page in pages) {
      for (final m in links.allMatches(page.readAsStringSync())) {
        final link = m[1]!;
        if (link.startsWith(RegExp('https?:'))) continue;
        final parts = link.split('#');
        final file = parts.first.replaceFirst(RegExp(r'^\.?/'), '');
        final path = file.isEmpty
            ? (link.startsWith('#') ? page.path : 'website/index.html')
            : 'website/$file'.replaceFirst(
                'website/photos/',
                'assets/exercises/',
              );
        expect(File(path).existsSync(), isTrue, reason: '${page.path}: $link');
        if (parts.length > 1) {
          expect(_read(path), contains('id="${parts[1]}"'), reason: link);
        }
      }
    }
  });

  test('the offline copy is whole', () {
    final list = _read('website/sw.js');
    final kept = {
      for (final m in RegExp(r"'([\w./-]+\.\w+)'").allMatches(list)) m[1]!,
      for (final m in RegExp(
        r"'([a-z-]+)'",
      ).allMatches(list.substring(list.indexOf('...['), list.indexOf('].map'))))
        'img/${m[1]}.webp',
    };
    for (final file in kept) {
      expect(File('website/$file').existsSync(), isTrue, reason: file);
    }
    for (final f in Directory('website/img').listSync()) {
      expect(kept, contains(f.path.replaceFirst('website/', '')));
    }
  });
}
