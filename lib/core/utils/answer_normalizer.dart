class AnswerNormalizer {
  static String normalizeEnglish(String input) {
    return input.trim().toLowerCase().replaceAll(RegExp(r'\\s+'), ' ');
  }

  static String normalizeChinese(String input) {
    return input
        .trim()
        .replaceAll('，', ',')
        .replaceAll('；', ';')
        .replaceAll(RegExp(r'\\s+'), '');
  }

  static bool matchesChineseMeaning({
    required String input,
    required String expected,
  }) {
    final normalizedInput = normalizeChinese(input);
    final expectedParts = expected
        .split(RegExp(r'[,;/；，、]'))
        .map(normalizeChinese)
        .where((e) => e.isNotEmpty)
        .toList();
    return expectedParts.any((part) => normalizedInput.contains(part) || part.contains(normalizedInput));
  }
}
