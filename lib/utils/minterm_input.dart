/// Parsing helpers for Σm-style minterm input.
///
/// Students write the function as a minterm list — `Σm(0,1,4,5)`, `0 1 4 5`,
/// `m0,m1` — rather than as an expression. These helpers turn whatever they
/// typed into the `Set<int>` that `KarnaughSolver.solve` expects.
library;

/// Parses a free-form minterm list into indices valid for [rowCount] rows.
///
/// Accepts any non-digit separator, so `Σm(0,1,4,5)`, `0 1 4 5` and
/// `m0, m1, m4` all parse the same. Indices at or above [rowCount] are
/// dropped: they address a row that doesn't exist for this variable count,
/// and silently keeping them would point at the wrong row after a resize.
Set<int> parseMintermList(String input, {required int rowCount}) {
  final result = <int>{};
  for (final chunk in input.split(RegExp(r'[^0-9]+'))) {
    if (chunk.isEmpty) continue;
    final value = int.tryParse(chunk);
    if (value != null && value >= 0 && value < rowCount) {
      result.add(value);
    }
  }
  return result;
}

/// Formats [minterms] for display in the input field: sorted, comma-separated.
String formatMintermList(Set<int> minterms) {
  final sorted = minterms.toList()..sort();
  return sorted.join(', ');
}

/// Drops every minterm that no longer addresses a row once the table has
/// [rowCount] rows. Used when the variable count changes.
Set<int> clampMinterms(Set<int> minterms, {required int rowCount}) =>
    minterms.where((m) => m < rowCount).toSet();
