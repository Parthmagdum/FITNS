/// Supersets: exercises done one after another, a set of each in turn, with
/// the rest only after the last of them.
///
/// Each exercise of a workout (or routine) carries a group number, or null.
/// Only *neighbours* sharing a group count as a superset — so moving an
/// exercise away from its partner quietly splits them, and nothing here ever
/// has to repair a group that came apart.
library;

/// Whether each exercise is joined to the one after it: one fewer than
/// [groups], since the last has no next.
List<bool> supersetLinks(List<int?> groups) => [
  for (var i = 0; i + 1 < groups.length; i++)
    groups[i] != null && groups[i] == groups[i + 1],
];

/// Group numbers from [links] (see [supersetLinks]) for [count] exercises:
/// each run of joined exercises gets the index of its first, and an
/// exercise joined to nothing gets null.
List<int?> supersetGroups(List<bool> links, int count) {
  final groups = List<int?>.filled(count, null);
  for (var i = 0; i < count; i++) {
    final joinedBefore = i > 0 && i - 1 < links.length && links[i - 1];
    final joinedAfter = i < links.length && links[i];
    if (joinedBefore) {
      groups[i] = groups[i - 1];
    } else if (joinedAfter) {
      groups[i] = i;
    }
  }
  return groups;
}

/// The superset run [index] belongs to, as first and last index; null when
/// it's on its own.
({int first, int last})? supersetRun(List<int?> groups, int index) {
  final links = supersetLinks(groups);
  var first = index;
  while (first > 0 && links[first - 1]) {
    first--;
  }
  var last = index;
  while (last < links.length && links[last]) {
    last++;
  }
  return first == last ? null : (first: first, last: last);
}

/// Whether finishing a set of exercise [index] starts the rest: always on
/// its own, and in a superset only after the last of the run.
bool restsAfter(List<int?> groups, int index) {
  final run = supersetRun(groups, index);
  return run == null || run.last == index;
}

/// A label for each exercise in a superset — "A1", "A2", then "B1" for the
/// next superset — and null for one on its own.
List<String?> supersetLabels(List<int?> groups) {
  final labels = List<String?>.filled(groups.length, null);
  var letter = 0;
  var i = 0;
  while (i < groups.length) {
    final run = supersetRun(groups, i);
    if (run == null) {
      i++;
      continue;
    }
    final name = String.fromCharCode(0x41 + letter % 26);
    for (var j = run.first; j <= run.last; j++) {
      labels[j] = '$name${j - run.first + 1}';
    }
    letter++;
    i = run.last + 1;
  }
  return labels;
}

/// What comes after a set is ticked: which exercise, and which of its sets
/// (both 0-based). [done] holds each exercise's sets, true when done —
/// already counting the one just ticked, set [set] of exercise [index].
/// Null when every set is done.
///
/// In a superset it goes round the run — A1, A2, back to A1 — until the run
/// is finished; otherwise it stays on the exercise until its sets are done.
/// Then the first exercise after with a set left, else the first before.
({int exercise, int set})? nextSet(
  List<List<bool>> done,
  List<int?> groups, {
  required int index,
}) {
  int? firstOpen(int i) {
    final at = done[i].indexOf(false);
    return at < 0 ? null : at;
  }

  final run = supersetRun(groups, index);
  if (run != null) {
    final size = run.last - run.first + 1;
    for (var step = 1; step <= size; step++) {
      final i = run.first + (index - run.first + step) % size;
      if (firstOpen(i) case final s?) return (exercise: i, set: s);
    }
  } else if (firstOpen(index) case final s?) {
    return (exercise: index, set: s);
  }
  for (var step = 1; step < done.length; step++) {
    final i = (index + step) % done.length;
    if (firstOpen(i) case final s?) return (exercise: i, set: s);
  }
  return null;
}
