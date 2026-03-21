class VocabularySource {
  const VocabularySource({
    required this.id,
    required this.name,
    required this.code,
    required this.type,
    this.baseUrl,
    this.isEnabled = true,
  });

  final String id;
  final String name;
  final String code;
  final String type;
  final String? baseUrl;
  final bool isEnabled;
}
