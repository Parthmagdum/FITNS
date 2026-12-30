import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/dates.dart';
import '../../core/food/ai_food.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../../core/energy.dart';

/// The AI chat apps offered by name; anything else through the share sheet.
const _aiApps = [
  (label: 'ChatGPT', package: 'com.openai.chatgpt'),
  (label: 'Gemini', package: 'com.google.android.apps.bard'),
];

/// Add food with an AI: send it FITNS's prompt (the food list and the
/// reply format), take a photo of the plate there, paste its answer here.
/// Every food is kept in Your foods — one already there is reused, a new
/// one is created — and, unless turned off, logged to the chosen meal on
/// [day]. A whole thali can go in at once: each item, or the plate as one
/// food. Pops with what was added, for an "Added …" message.
class AiFoodScreen extends ConsumerStatefulWidget {
  const AiFoodScreen({super.key, required this.day, required this.meal});

  final DateTime day;
  final Meal meal;

  @override
  ConsumerState<AiFoodScreen> createState() => _AiFoodScreenState();
}

class _AiFoodScreenState extends ConsumerState<AiFoodScreen> {
  final _answer = TextEditingController();
  final _plateName = TextEditingController();
  List<AiFood> _found = const [];
  Set<int> _picked = {};
  var _log = true;
  var _asPlate = false;
  var _saving = false;
  late Meal _meal = widget.meal;

  @override
  void dispose() {
    _answer.dispose();
    _plateName.dispose();
    super.dispose();
  }

  void _read() {
    final found = parseAiFoods(_answer.text);
    final plate = parseAiPlate(_answer.text);
    setState(() {
      _found = found;
      _picked = {for (var i = 0; i < found.length; i++) i};
      _plateName.text = plate ?? '${_meal.label} plate';
    });
  }

  String get _prompt =>
      aiFoodPrompt(ref.read(foodsProvider).valueOrNull ?? const []);

  /// Copies the prompt, and opens [package] with it (the share sheet when
  /// null). Copied too, for an app that opens without the text in it.
  Future<void> _send(String? package, String label) async {
    final prompt = _prompt;
    await Clipboard.setData(ClipboardData(text: prompt));
    final opened = await ref
        .read(shareTextProvider)
        .send(prompt, package: package);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            opened
                ? 'Prompt copied too: if $label opens empty, paste it.'
                : package == null
                ? 'Prompt copied. Paste it into your AI app.'
                : "$label isn't installed. Prompt copied: paste it into "
                      'any AI app.',
          ),
        ),
      );
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text == null || text.trim().isEmpty) return;
    _answer.text = text;
    _read();
  }

  Future<void> _add() async {
    final chosen = [
      for (final (i, f) in _found.indexed)
        if (_picked.contains(i)) f,
    ];
    if (chosen.isEmpty) return;
    setState(() => _saving = true);
    final db = ref.read(dbProvider);
    final saved = [...?ref.read(foodsProvider).valueOrNull];
    var created = 0;

    /// The saved food named like [f], created (and kept) if there's none.
    Future<FoodRow?> keep(AiFood f) async {
      final old = savedFoodNamed(saved, f.name);
      if (old != null) return old;
      final id = await db.saveFood(
        name: f.name,
        servingLabel: f.serving,
        kcal: f.kcal,
        proteinTenths: (f.protein * 10).round(),
        carbsTenths: (f.carbs * 10).round(),
        fatTenths: (f.fat * 10).round(),
      );
      final food = await db.foodById(id);
      if (food != null) {
        saved.add(food);
        created++;
      }
      return food;
    }

    Future<void> log(FoodRow? food, double eaten) async {
      if (food == null || !_log) return;
      await db.logFood(
        food,
        servingsHundredths: (eaten * 100).round(),
        day: widget.day,
        meal: _meal,
        at: momentOn(widget.day),
      );
    }

    final plate = chosen.length > 1 && _asPlate;
    // Every item is kept in Your foods, so it's there to pick next time.
    final kept = [for (final f in chosen) await keep(f)];
    String what;
    if (plate) {
      final name = _plateName.text.trim().isEmpty
          ? '${_meal.label} plate'
          : _plateName.text.trim();
      final p = plateOf(name, chosen);
      await log(await keep(p), 1);
      what = p.name;
    } else {
      for (final (i, f) in chosen.indexed) {
        await log(kept[i], f.eaten);
      }
      what = chosen.length == 1 ? chosen.single.name : '${chosen.length} foods';
    }
    if (!mounted) return;
    final news = created == 0
        ? ''
        : created == 1
        ? ' · 1 new food saved'
        : ' · $created new foods saved';
    context.pop(
      _log ? '$what to ${_meal.label}$news' : '$what to Your foods$news',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.muted);
    final saved = ref.watch(foodsProvider).valueOrNull ?? const [];
    final picked = _picked.length;
    final newCount = [
      for (final (i, f) in _found.indexed)
        if (_picked.contains(i) && savedFoodNamed(saved, f.name) == null) f,
    ].length;
    final kcal = [
      for (final (i, f) in _found.indexed)
        if (_picked.contains(i)) f.kcal * f.eaten,
    ].fold(0.0, (a, b) => a + b);

    Widget step(int n, String title, Widget body) => SectionCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: theme.accent,
                child: Text(
                  '$n',
                  style: TextStyle(
                    color: theme.onAccent,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
            ],
          ),
          const SizedBox(height: 10),
          body,
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Add with AI')),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          32 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
            child: Text(
              'Snap your plate in ChatGPT, Gemini or any AI app. FITNS gives '
              'it your food list and the exact format; you paste its answer '
              'back here. FITNS itself sends nothing anywhere.',
              style: muted,
            ),
          ),
          step(
            1,
            'Send the prompt to an AI',
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    for (final (i, app) in _aiApps.indexed) ...[
                      if (i > 0) const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.icon(
                          key: Key('ai-${app.label}'),
                          onPressed: () => _send(app.package, app.label),
                          icon: const Icon(Icons.auto_awesome, size: 18),
                          label: Text(app.label),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('ai-other'),
                        onPressed: () => _send(null, 'The app'),
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: const Text('Other app'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('ai-copy'),
                        onPressed: () async {
                          await Clipboard.setData(ClipboardData(text: _prompt));
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(content: Text('Prompt copied')),
                            );
                        },
                        icon: const Icon(Icons.copy, size: 18),
                        label: const Text('Copy prompt'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          step(
            2,
            'Take a photo there',
            Text(
              'In the AI app, tap the camera or + button, take a photo of '
              'your food and send it with the prompt. It replies with lines '
              'that start with FOOD. Copy the whole reply.',
              style: muted,
            ),
          ),
          const SizedBox(height: 12),
          step(
            3,
            'Paste the answer',
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const Key('ai-answer'),
                  controller: _answer,
                  minLines: 3,
                  maxLines: 8,
                  onChanged: (_) => _read(),
                  decoration: InputDecoration(
                    hintText:
                        'FOOD | Poha | 1 plate (150 g) | 1 | 250 | 5 | 40 | 8',
                    suffixIcon: IconButton(
                      key: const Key('ai-paste'),
                      tooltip: 'Paste',
                      icon: const Icon(Icons.content_paste),
                      onPressed: _paste,
                    ),
                  ),
                ),
                if (_answer.text.trim().isNotEmpty && _found.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      'No FOOD lines found. Ask the AI to "reply only in the '
                      'format", then paste again.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (_found.isNotEmpty) ...[
            SectionLabel('Found ${_found.length}'),
            Card(
              child: Column(
                children: [
                  for (final (i, f) in _found.indexed)
                    CheckboxListTile(
                      key: Key('ai-food-$i'),
                      value: _picked.contains(i),
                      onChanged: (on) => setState(
                        () => on == true ? _picked.add(i) : _picked.remove(i),
                      ),
                      title: Text(f.name),
                      subtitle: Text(
                        '${_amount(f)} · ${inEnergy((f.kcal * f.eaten).round())} $energyName\n'
                        'P ${_g(f.protein * f.eaten)} · '
                        'C ${_g(f.carbs * f.eaten)} · '
                        'F ${_g(f.fat * f.eaten)}'
                        '${savedFoodNamed(saved, f.name) != null ? ' · in Your foods' : ' · new, will be saved'}',
                      ),
                      isThreeLine: true,
                    ),
                ],
              ),
            ),
            if (newCount > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
                child: Text(
                  newCount == 1
                      ? "1 food isn't in Your foods yet: it will be created "
                            'and kept there.'
                      : "$newCount foods aren't in Your foods yet: they will "
                            'be created and kept there.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    key: const Key('ai-log'),
                    title: Text('Log to ${_meal.label}'),
                    subtitle: Text(
                      _log
                          ? '${inEnergy(kcal.round())} $energyName, all $picked at once, as '
                                'eaten in the photo'
                          : 'Only save them to Your foods',
                    ),
                    value: _log,
                    onChanged: (v) => setState(() => _log = v),
                  ),
                  if (_log)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          for (final m in Meal.values)
                            ChoiceChip(
                              key: Key('ai-meal-${m.name}'),
                              label: Text(m.label),
                              selected: _meal == m,
                              onSelected: (_) => setState(() => _meal = m),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            if (picked > 1) ...[
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      key: const Key('ai-plate'),
                      title: const Text(
                        'Also save the whole plate as one food',
                      ),
                      subtitle: const Text(
                        'Log the thali as one item, and add it in one tap '
                        'next time',
                      ),
                      value: _asPlate,
                      onChanged: (v) => setState(() => _asPlate = v),
                    ),
                    if (_asPlate)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: TextField(
                          key: const Key('ai-plate-name'),
                          controller: _plateName,
                          decoration: const InputDecoration(
                            labelText: 'Plate name',
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            FilledButton.icon(
              key: const Key('ai-add'),
              onPressed: picked == 0 || _saving ? null : _add,
              icon: const Icon(Icons.check),
              label: Text(
                picked == 1
                    ? 'Add 1 food'
                    : _asPlate
                    ? 'Add the plate ($picked foods)'
                    : 'Add all $picked foods',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String _g(double grams) =>
    '${grams < 10 ? grams.toStringAsFixed(1) : grams.round()} g';

/// "1 plate (150 g)", or "1.5 × 1 plate (150 g)".
String _amount(AiFood f) {
  if (f.eaten == 1) return f.serving;
  final n = f.eaten == f.eaten.roundToDouble()
      ? f.eaten.round().toString()
      : f.eaten.toStringAsFixed(1);
  return '$n × ${f.serving}';
}
