enum CourierProvider {
  steadfast,
  pathao,
  redx,
}

class CourierConfig {
  final CourierProvider provider;
  final String name;
  final bool isConfigured;
  final bool isActive;
  final String? maskedCredentials;

  const CourierConfig({
    required this.provider,
    required this.name,
    this.isConfigured = false,
    this.isActive = false,
    this.maskedCredentials,
  });

  CourierConfig copyWith({
    CourierProvider? provider,
    String? name,
    bool? isConfigured,
    bool? isActive,
    String? maskedCredentials,
  }) {
    return CourierConfig(
      provider: provider ?? this.provider,
      name: name ?? this.name,
      isConfigured: isConfigured ?? this.isConfigured,
      isActive: isActive ?? this.isActive,
      maskedCredentials: maskedCredentials ?? this.maskedCredentials,
    );
  }
}
