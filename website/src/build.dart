/// Writes the parts of the website that come from the app: the exercises,
/// foods and privacy pages, the numbers on the home page, and live.js, the
/// app's own code for the "log anything" box and the coach. Run it from the
/// top of the repository after changing any of them:
///
///     dart run website/src/build.dart
library;

import 'dart:convert';
import 'dart:io';

import 'package:fitns/data/exercise_guides.dart';
import 'package:fitns/data/food_library.dart';
import 'package:fitns/data/image_assets.dart';
import 'package:fitns/data/seed_exercises.dart';
import 'package:fitns/data/tables.dart' show Equipment, MuscleGroup;

const _esc = HtmlEscape(HtmlEscapeMode.element);
String esc(String s) => _esc.convert(s);

void main() {
  _write('exercises.html', exercisesPage());
  _write('foods.html', foodsPage());
  _write('privacy.html', privacyPage(File('PRIVACY.md').readAsStringSync()));
  _write('index.html', homePage(File('website/index.html').readAsStringSync()));
  final js = Process.runSync(Platform.resolvedExecutable, [
    'compile', 'js', '-O4', '--csp', '--no-source-maps', //
    '-o', 'website/live.js', 'website/src/live.dart',
  ]);
  if (js.exitCode != 0) {
    stderr.write(js.stdout);
    exit(js.exitCode);
  }
  final deps = File('website/live.js.deps');
  if (deps.existsSync()) deps.deleteSync();
  stdout.writeln('live.js ${File('website/live.js').lengthSync()} bytes');
}

void _write(String name, String html) {
  File('website/$name').writeAsStringSync(html);
  stdout.writeln('$name ${html.length} characters');
}

/// The home page, counting what's in the app today.
String homePage(String html) => html
    .replaceFirst(
      RegExp(r'\d+ exercises</a>'),
      '${seedExercises.length} exercises</a>',
    )
    .replaceFirst(
      RegExp(r'\d+ of them with photos'),
      '${exercisePhotoCounts.length} of them with photos',
    )
    .replaceFirst(
      RegExp(r'\d+ everyday foods</a>'),
      '${foodLibrary.length} everyday foods</a>',
    );

const mark =
    '<svg viewBox="0 0 44 51" aria-hidden="true"><path d="M0 50.6h8.6l10.4-37.4'
    'h-8.5zM10.5 13.2 32.4 7l-.4 7-14.5 4.7zM31.3 0 44 4.7 32.1 16.3zM14.7 28.8'
    'l12.5-3.1-.4 7-14.1 3.1z"/></svg>';

/// One page, dressed like the home page.
String page({
  required String file,
  required String title,
  required String description,
  required String body,
  bool lists = false,
}) {
  String nav(String to, String label) =>
      '<a href="$to"${to == file ? ' aria-current="page"' : ''}>$label</a>';
  final links =
      '${nav('exercises.html', 'Exercises')}\n      '
      '${nav('foods.html', 'Foods')}\n      '
      '${nav('privacy.html', 'Privacy')}';
  return '''
<!doctype html>
<!-- Written by website/src/build.dart. Change that, not this. -->
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(title)}</title>
<meta name="description" content="${esc(description)}">
<link rel="canonical" href="https://fitns.exosynk.com/$file">
<meta property="og:type" content="website">
<meta property="og:site_name" content="FITNS">
<meta property="og:title" content="${esc(title)}">
<meta property="og:description" content="${esc(description)}">
<meta property="og:url" content="https://fitns.exosynk.com/$file">
<meta property="og:image" content="https://fitns.exosynk.com/og.png">
<meta name="twitter:card" content="summary_large_image">
<meta name="theme-color" content="#FF6A1F">
<link rel="icon" href="favicon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="apple-touch-icon.png">
<link rel="preload" href="fonts/dela-gothic-one.woff2" as="font" type="font/woff2" crossorigin>
<link rel="preload" href="fonts/anek-latin.woff2" as="font" type="font/woff2" crossorigin>
<script src="base.js"></script>
<link rel="stylesheet" href="styles.css">
${lists ? '<script src="lists.js" defer></script>\n' : ''}</head>
<body>
<a class="skip" href="#main">Skip to the page</a>
<header class="hero top">
  <div class="wrap bar">
    <a class="brand" href="./" aria-label="FITNS, home">
      $mark
      <span>FITNS<i>.</i></span>
    </a>
    <nav aria-label="Main">
      $links
    </nav>
    <button class="theme" id="theme" type="button" aria-label="Switch between light and dark" hidden>
      <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9" fill="none" stroke="currentColor" stroke-width="2.5"/><path d="M12 3a9 9 0 0 1 0 18z" fill="currentColor"/></svg>
    </button>
    <a class="btn small" href="./#download"><span>Get FITNS</span></a>
  </div>
</header>
<main id="main">
$body
</main>
<footer>
  <div class="wrap">
    <a class="brand" href="./" aria-label="FITNS, home">
      $mark
      <span>FITNS<i>.</i></span>
    </a>
    <nav aria-label="Footer">
      <a href="./">Home</a>
      $links
      <a href="https://github.com/Parthmagdum/FITNS">Source code</a>
      <a href="https://github.com/Parthmagdum/FITNS/blob/main/CREDITS.md">Credits</a>
    </nav>
    <p>© 2026 Parth Magdum. MIT License. The advice in FITNS is general, not medical. Ask a doctor before changing how you eat or train if you're under 18, pregnant or living with a health condition.</p>
  </div>
</footer>
</body>
</html>
''';
}

/// The words a page's search looks through.
String _find(Iterable<String> parts) => esc(
  parts.join(' ').toLowerCase().replaceAll(RegExp(r'[^a-z0-9%]+'), ' ').trim(),
).replaceAll('"', '');

// ── Exercises ───────────────────────────────────────────────────────────────

String exercisesPage() {
  final n = seedExercises.length;
  final out = StringBuffer();
  for (final muscle in MuscleGroup.values) {
    final here = seedExercises.where((e) => e.muscle == muscle).toList();
    if (here.isEmpty) continue;
    out.write('''
    <section data-group aria-labelledby="m-${muscle.name}">
      <h2 id="m-${muscle.name}">${esc(muscle.label)}</h2>
''');
    for (final e in here) {
      final guide = exerciseGuides[e.key]!;
      final photos = exercisePhotoCounts[e.key] ?? 0;
      out.write('''
      <details class="move" id="${e.key}" data-pick="${e.equipment.name}" data-find="${_find([e.name, e.muscle.label, e.equipment.label])}">
        <summary><b>${esc(e.name)}</b> <span>${esc(e.equipment.label)}</span></summary>
        <div>
''');
      if (photos > 0) {
        out.write('          <p class="photos">');
        for (var i = 0; i < photos; i++) {
          out.write(
            '<img src="photos/${e.key}_$i.webp" width="600" height="450" '
            'alt="${esc(e.name)}, ${i == 0 ? 'start' : 'finish'}" '
            'loading="lazy">',
          );
        }
        out.write('</p>\n');
      }
      out.write('          <ol>');
      for (final s in guide.steps) {
        out.write('<li>${esc(s)}</li>');
      }
      out.write('</ol>\n');
      if (guide.tips.isNotEmpty) {
        out.write('          <ul>');
        for (final t in guide.tips) {
          out.write('<li>${esc(t)}</li>');
        }
        out.write('</ul>\n');
      }
      out.write('        </div>\n      </details>\n');
    }
    out.write('    </section>\n');
  }
  final gear = [
    for (final q in Equipment.values)
      if (seedExercises.any((e) => e.equipment == q)) q,
  ];
  return page(
    file: 'exercises.html',
    title: 'How to do $n gym and home exercises, step by step | FITNS',
    description:
        'Steps, form cues and photos for $n exercises, from the bench press '
        'to the wall sit. Filter by the equipment you have. The same guides '
        'work offline in the FITNS app.',
    lists: true,
    body:
        '''
<div class="hero inner">
  <div class="wrap title">
    <h1>How to do $n exercises</h1>
    <p class="lede">Steps, form cues and photos, the same as in the app. There they sit next to your sets and work offline.</p>
    <form class="tools" id="tools" hidden>
      <label for="find">Find an exercise</label>
      <input id="find" type="search" placeholder="squat" autocomplete="off" enterkeyhint="done">
      <fieldset class="chips"><legend>With</legend>
        <label><input type="radio" name="pick" value="" checked><span>Anything</span></label>
${[for (final q in gear) '        <label><input type="radio" name="pick" value="${q.name}"><span>${esc(q.label)}</span></label>'].join('\n')}
      </fieldset>
      <p id="count" role="status"></p>
    </form>
  </div>
</div>
<div class="wrap moves">
$out  <p class="fine">Photos by <a href="https://github.com/yuhonas/free-exercise-db">free-exercise-db</a>, in the public domain. Stop if something hurts.</p>
</div>''',
  );
}

// ── Foods ───────────────────────────────────────────────────────────────────

String _g(double v) =>
    v == v.roundToDouble() ? '${v.round()}' : v.toStringAsFixed(1);

String foodsPage() {
  final n = foodLibrary.length;
  final out = StringBuffer();
  for (final shelf in foodCategories) {
    out.write('''
    <tbody data-group>
      <tr class="shelf"><th colspan="5" scope="rowgroup">${esc(shelf.label)}</th></tr>
''');
    for (final f in shelf.foods) {
      out.write(
        '      <tr data-find="${_find([f.name])}" data-kcal="${f.kcal}" '
        'data-protein="${_g(f.protein)}"><th scope="row"><span>${esc(f.name)} '
        '<small>${esc(f.serving)}</small></span></th>'
        '<td>${f.kcal}</td><td>${_g(f.protein)}</td>'
        '<td>${_g(f.carbs)}</td><td>${_g(f.fat)}</td></tr>\n',
      );
    }
    out.write('    </tbody>\n');
  }
  return page(
    file: 'foods.html',
    title: 'Calories in roti, dal, poha and ${n - 3} more foods | FITNS',
    description:
        'Calories, protein, carbs and fat in $n everyday foods, most of them '
        'Indian: roti, rice, dal, paneer, idli, biryani, chai and more, per '
        'normal serving.',
    lists: true,
    body:
        '''
<div class="hero inner">
  <div class="wrap title">
    <h1>What's in $n everyday foods</h1>
    <p class="lede">Per normal serving, the way FITNS logs them. Recipes and brands vary, and in the app you can change any of it.</p>
    <form class="tools" id="tools" hidden>
      <label for="find">Find a food</label>
      <input id="find" type="search" placeholder="paneer" autocomplete="off" enterkeyhint="done">
      <p class="sort"><label for="sort">Show</label>
        <select id="sort"><option value="">by shelf</option><option value="protein">most protein first</option><option value="kcal">most calories first</option></select></p>
      <p id="count" role="status"></p>
    </form>
  </div>
</div>
<div class="wrap foods">
  <table id="foods">
    <thead><tr><th scope="col">Food</th><th scope="col">Calories</th><th scope="col">Protein</th><th scope="col">Carbs</th><th scope="col">Fat</th></tr></thead>
$out  </table>
  <p class="fine">Protein, carbs and fat in grams. Typical values, not measurements of your plate.</p>
</div>''',
  );
}

// ── Privacy ─────────────────────────────────────────────────────────────────

/// What the policy doesn't cover: this site.
const _site = '''
    <h2 id="website">This website</h2>
    <p>fitns.exosynk.com sets no cookies and has no analytics, ads or trackers, and its fonts come from the site itself. What you type into the boxes on the home page stays in your browser.</p>
    <p>Your browser remembers whether you chose light or dark, and keeps a copy of the site so it opens offline. To show today's version, the home page asks GitHub's public API; downloads come from GitHub too, or from Google Play. The site is hosted by Vercel. Like any web host they see your IP address when you visit, and their own policies apply: <a href="https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement">GitHub</a>, <a href="https://vercel.com/legal/privacy-policy">Vercel</a>.</p>
    <h2 id="medical">Not medical advice</h2>
    <p>Goals, estimates and suggestions in FITNS are general. Ask a doctor before changing how you eat or train if you're under 18, pregnant or living with a health condition.</p>
''';

String privacyPage(String policy) {
  final text = policy.replaceFirst(RegExp(r'^# .*\n'), '');
  return page(
    file: 'privacy.html',
    title: 'FITNS privacy policy',
    description:
        'FITNS has no internet access and collects nothing. What the app '
        'stores, what each permission is for, and what CONECTR gets if you '
        'switch it on.',
    body: '''
<div class="hero inner">
  <div class="wrap title">
    <h1>Privacy</h1>
  </div>
</div>
<div class="wrap prose">
${markdown(text)}$_site</div>''',
  );
}

/// Just enough Markdown for PRIVACY.md: headings, paragraphs, lists, links,
/// bold, italics and code.
String markdown(String text) {
  final out = StringBuffer();
  var list = false;
  for (final block in _blocks(text)) {
    final item = block.startsWith('- ');
    if (list && !item) out.write('    </ul>\n');
    if (!list && item) out.write('    <ul>\n');
    list = item;
    if (item) {
      out.write('      <li>${_inline(block.substring(2))}</li>\n');
    } else if (block.startsWith('## ')) {
      out.write('    <h2>${_inline(block.substring(3))}</h2>\n');
    } else {
      out.write('    <p>${_inline(block)}</p>\n');
    }
  }
  if (list) out.write('    </ul>\n');
  return out.toString();
}

Iterable<String> _blocks(String text) sync* {
  final lines = <String>[];
  for (final line in [...text.split('\n'), '']) {
    final starts = line.startsWith('- ') || line.startsWith('## ');
    if ((line.trim().isEmpty || starts) && lines.isNotEmpty) {
      yield lines.join(' ');
      lines.clear();
    }
    if (line.trim().isNotEmpty) lines.add(line.trim());
  }
}

String _inline(String s) => esc(s)
    .replaceAllMapped(RegExp('`([^`]+)`'), (m) => '<code>${m[1]}</code>')
    .replaceAllMapped(
      RegExp(r'\[([^\]]+)\]\(([^)]+)\)'),
      (m) => '<a href="${m[2]}">${m[1]}</a>',
    )
    .replaceAllMapped(
      RegExp(r'&lt;(https?://[^&]+)&gt;'),
      (m) => '<a href="${m[1]}">${m[1]}</a>',
    )
    .replaceAllMapped(
      RegExp(r'\*\*([^*]+)\*\*'),
      (m) => '<strong>${m[1]}</strong>',
    )
    .replaceAllMapped(RegExp(r'^_([^_]+)_$'), (m) => '<em>${m[1]}</em>');
