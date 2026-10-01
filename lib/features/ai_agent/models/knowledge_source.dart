enum KnowledgeSourceType { website, file }

class KnowledgeSource {
  final String id;
  final KnowledgeSourceType type;
  final String title;
  final String subtitle;
  final String status;
  final DateTime createdAt;

  const KnowledgeSource({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.status = 'Synced',
    required this.createdAt,
  });

  KnowledgeSource copyWith({
    String? id,
    KnowledgeSourceType? type,
    String? title,
    String? subtitle,
    String? status,
    DateTime? createdAt,
  }) {
    return KnowledgeSource(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
