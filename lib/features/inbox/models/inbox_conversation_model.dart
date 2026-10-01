enum ChannelType {
  whatsapp,
  facebook,
  instagram,
  webchat,
}

enum ChannelFilterType {
  all(label: 'All Channels'),
  whatsapp(label: 'WhatsApp'),
  facebook(label: 'Facebook'),
  instagram(label: 'Instagram'),
  webchat(label: 'Webchat');

  final String label;
  const ChannelFilterType({required this.label});
}

enum ContactFilterType {
  allContacts(label: 'All Contacts', count: 60),
  assignedToMe(label: 'Assigned to Me', count: 14),
  orderRequest(label: 'Order Request', count: 11),
  unreplied(label: 'Unreplied', count: 11),
  needHuman(label: 'Need Human', count: 12),
  resolved(label: 'Resolved', count: 10);

  final String label;
  final int count;

  const ContactFilterType({required this.label, required this.count});
}

class InboxConversationModel {
  final String id;
  final String customerName;
  final String lastMessage;
  final String time;
  final ChannelType channel;
  final String statusTag;
  final String categoryTag;
  final int unreadCount;
  final String avatarPath;
  final ContactFilterType contactCategory;

  const InboxConversationModel({
    required this.id,
    required this.customerName,
    required this.lastMessage,
    required this.time,
    required this.channel,
    required this.statusTag,
    required this.categoryTag,
    this.unreadCount = 0,
    required this.avatarPath,
    this.contactCategory = ContactFilterType.allContacts,
  });

  InboxConversationModel copyWith({
    String? id,
    String? customerName,
    String? lastMessage,
    String? time,
    ChannelType? channel,
    String? statusTag,
    String? categoryTag,
    int? unreadCount,
    String? avatarPath,
    ContactFilterType? contactCategory,
  }) {
    return InboxConversationModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      lastMessage: lastMessage ?? this.lastMessage,
      time: time ?? this.time,
      channel: channel ?? this.channel,
      statusTag: statusTag ?? this.statusTag,
      categoryTag: categoryTag ?? this.categoryTag,
      unreadCount: unreadCount ?? this.unreadCount,
      avatarPath: avatarPath ?? this.avatarPath,
      contactCategory: contactCategory ?? this.contactCategory,
    );
  }
}
