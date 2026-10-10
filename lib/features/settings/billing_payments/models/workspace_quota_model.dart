class WorkspaceQuotaModel {
  final int aiMessagesUsed;
  final int aiMessagesCap;
  final int teamSeatsUsed;
  final int teamSeatsCap;
  final int catalogProductsUsed;
  final bool isCatalogUnlimited;
  final int knowledgeSourcesUsed;
  final int knowledgeSourcesCap;

  const WorkspaceQuotaModel({
    required this.aiMessagesUsed,
    required this.aiMessagesCap,
    required this.teamSeatsUsed,
    required this.teamSeatsCap,
    required this.catalogProductsUsed,
    this.isCatalogUnlimited = true,
    required this.knowledgeSourcesUsed,
    required this.knowledgeSourcesCap,
  });

  double get aiMessagesPercentage {
    if (aiMessagesCap <= 0) return 0.0;
    return (aiMessagesUsed / aiMessagesCap).clamp(0.0, 1.0);
  }

  int get availableSeats => (teamSeatsCap - teamSeatsUsed).clamp(0, teamSeatsCap);

  WorkspaceQuotaModel copyWith({
    int? aiMessagesUsed,
    int? aiMessagesCap,
    int? teamSeatsUsed,
    int? teamSeatsCap,
    int? catalogProductsUsed,
    bool? isCatalogUnlimited,
    int? knowledgeSourcesUsed,
    int? knowledgeSourcesCap,
  }) {
    return WorkspaceQuotaModel(
      aiMessagesUsed: aiMessagesUsed ?? this.aiMessagesUsed,
      aiMessagesCap: aiMessagesCap ?? this.aiMessagesCap,
      teamSeatsUsed: teamSeatsUsed ?? this.teamSeatsUsed,
      teamSeatsCap: teamSeatsCap ?? this.teamSeatsCap,
      catalogProductsUsed: catalogProductsUsed ?? this.catalogProductsUsed,
      isCatalogUnlimited: isCatalogUnlimited ?? this.isCatalogUnlimited,
      knowledgeSourcesUsed: knowledgeSourcesUsed ?? this.knowledgeSourcesUsed,
      knowledgeSourcesCap: knowledgeSourcesCap ?? this.knowledgeSourcesCap,
    );
  }
}
