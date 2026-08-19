/// Extracts a list out of a raw JSON payload regardless of nesting depth.
///
/// The doctor-app endpoints aren't consistent about how a list comes back -
/// some return it bare, some wrap it as `{data: [...]}`, and some nest it a
/// level deeper as `{data: {<key>: [...]}}` (e.g. `{data: {breaks: [...]}}`).
/// A hard `as List` cast against whichever of those shapes doesn't match
/// throws a runtime type error instead of failing gracefully - this walks
/// the payload defensively and returns null if no list is found under any
/// of the candidate shapes, so callers can fall back to an empty list.
///
/// [keys] lists the possible key names the list might be nested under,
/// tried in order, in case the payload is `{data: {<key>: [...]}}`.
List<Map<String, dynamic>>? extractJsonList(
  dynamic root, {
  List<String> keys = const [],
}) {
  return extractRawJsonList(
    root,
    keys: keys,
  )?.whereType<Map<String, dynamic>>().toList();
}

/// Same nesting-tolerant walk as [extractJsonList], but for lists of
/// primitives (e.g. a list of test names) rather than a list of objects -
/// returns the raw, unfiltered list instead of casting each entry to a Map.
List<dynamic>? extractRawJsonList(
  dynamic root, {
  List<String> keys = const [],
}) {
  dynamic node = root;
  if (node is Map<String, dynamic> && node.containsKey('data')) {
    node = node['data'];
  }
  if (node is Map<String, dynamic>) {
    for (final key in keys) {
      final candidate = node[key];
      if (candidate is List) {
        node = candidate;
        break;
      }
    }
  }
  return node is List ? node : null;
}
