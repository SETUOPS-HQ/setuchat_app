enum CustomerChannel {
  facebook('Facebook'),
  webChat('Web Chat'),
  webWidget('Web Widget'),
  whatsApp('WhatsApp'),
  instagram('Instagram');

  final String label;
  const CustomerChannel(this.label);
}

enum VipTier {
  platinum('Platinum'),
  gold('Gold'),
  silver('Silver'),
  standard('Standard');

  final String label;
  const VipTier(this.label);
}

class CustomerMessagePreview {
  final String sender;
  final String text;
  final String time;
  final bool isCustomer;

  const CustomerMessagePreview({
    required this.sender,
    required this.text,
    required this.time,
    required this.isCustomer,
  });
}

class CustomerConversationThread {
  final String id;
  final CustomerChannel channel;
  final String timeAgo;
  final String status;
  final bool isAiAutopilot;
  final String lastMessage;
  final List<CustomerMessagePreview> previewMessages;

  const CustomerConversationThread({
    required this.id,
    required this.channel,
    required this.timeAgo,
    this.status = 'Resolved',
    this.isAiAutopilot = true,
    required this.lastMessage,
    this.previewMessages = const [],
  });
}

class CustomerModel {
  final String id;
  final String name;
  final String identifier;
  final String? avatarUrl;
  final CustomerChannel channel;
  final VipTier vipTier;
  final int conversationCount;
  final String lastActive;
  final List<String> tags;
  final String? email;
  final String? phone;
  final String? notes;
  final String location;
  final int totalOrders;
  final String lifetimeValue;
  final String? socialSearchQuery;
  final List<CustomerConversationThread> conversations;
  final DateTime createdAt;

  const CustomerModel({
    required this.id,
    required this.name,
    required this.identifier,
    this.avatarUrl,
    required this.channel,
    required this.vipTier,
    required this.conversationCount,
    required this.lastActive,
    this.tags = const [],
    this.email,
    this.phone,
    this.notes,
    this.location = 'Mirpur 1, Dhaka',
    this.totalOrders = 1,
    this.lifetimeValue = '৳8,000',
    this.socialSearchQuery,
    this.conversations = const [],
    required this.createdAt,
  });

  CustomerModel copyWith({
    String? id,
    String? name,
    String? identifier,
    String? avatarUrl,
    CustomerChannel? channel,
    VipTier? vipTier,
    int? conversationCount,
    String? lastActive,
    List<String>? tags,
    String? email,
    String? phone,
    String? notes,
    String? location,
    int? totalOrders,
    String? lifetimeValue,
    String? socialSearchQuery,
    List<CustomerConversationThread>? conversations,
    DateTime? createdAt,
  }) {
    return CustomerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      identifier: identifier ?? this.identifier,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      channel: channel ?? this.channel,
      vipTier: vipTier ?? this.vipTier,
      conversationCount: conversationCount ?? this.conversationCount,
      lastActive: lastActive ?? this.lastActive,
      tags: tags ?? this.tags,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
      location: location ?? this.location,
      totalOrders: totalOrders ?? this.totalOrders,
      lifetimeValue: lifetimeValue ?? this.lifetimeValue,
      socialSearchQuery: socialSearchQuery ?? this.socialSearchQuery,
      conversations: conversations ?? this.conversations,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
