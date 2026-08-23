abstract final class CatalogIdGenerator {
  /// Converts a display name to a stable lowercase slug (`anxiety_stress`).
  static String slugify(String input) {
    var slug = input.trim().toLowerCase();
    slug = slug.replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    slug = slug.replaceAll(RegExp(r'_+'), '_');
    slug = slug.replaceAll(RegExp(r'^_|_$'), '');
    if (slug.length > 64) {
      slug = slug.substring(0, 64).replaceAll(RegExp(r'_$'), '');
    }
    return slug;
  }

  /// Picks a unique slug, appending `_2`, `_3`, … when needed.
  static String generateUniqueId({
    required String nameEn,
    required Set<String> existingIds,
  }) {
    var base = slugify(nameEn);
    if (base.isEmpty) {
      base = 'item';
    }
    if (!existingIds.contains(base)) {
      return base;
    }

    var suffix = 2;
    while (true) {
      final suffixText = '_$suffix';
      final maxBaseLength = 64 - suffixText.length;
      final trimmedBase = base.length > maxBaseLength
          ? base.substring(0, maxBaseLength).replaceAll(RegExp(r'_$'), '')
          : base;
      final candidate = '$trimmedBase$suffixText';
      if (!existingIds.contains(candidate)) {
        return candidate;
      }
      suffix++;
    }
  }
}
