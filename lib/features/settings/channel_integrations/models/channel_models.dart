enum ChannelType {
  messenger,
  instagram,
  whatsapp,
  webchat,
}

class ConnectedAccount {
  final String id;
  final String name;
  final String platform;
  final String accountId;
  final bool isAiOn;
  final bool isVerified;

  const ConnectedAccount({
    required this.id,
    required this.name,
    required this.platform,
    required this.accountId,
    this.isAiOn = true,
    this.isVerified = true,
  });

  ConnectedAccount copyWith({
    String? id,
    String? name,
    String? platform,
    String? accountId,
    bool? isAiOn,
    bool? isVerified,
  }) {
    return ConnectedAccount(
      id: id ?? this.id,
      name: name ?? this.name,
      platform: platform ?? this.platform,
      accountId: accountId ?? this.accountId,
      isAiOn: isAiOn ?? this.isAiOn,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}
