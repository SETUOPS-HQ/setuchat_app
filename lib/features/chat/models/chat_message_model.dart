import '../../inbox/models/inbox_conversation_model.dart';

enum MessageSenderType {
  customer,
  agent,
  aiCopilot,
}

enum MessageDeliveryStatus {
  sending,
  sent,
  delivered,
  read,
}

class ChatMessage {
  final String id;
  final MessageSenderType senderType;
  final String text;
  final String time;
  final MessageDeliveryStatus status;
  final String? escalationTag;
  final String? avatarPath;
  final bool isDateDivider;
  final String? dateLabel;

  const ChatMessage({
    required this.id,
    this.senderType = MessageSenderType.customer,
    this.text = '',
    this.time = '',
    this.status = MessageDeliveryStatus.read,
    this.escalationTag,
    this.avatarPath,
    this.isDateDivider = false,
    this.dateLabel,
  });

  factory ChatMessage.dateDivider(String date) {
    return ChatMessage(
      id: 'divider_$date',
      isDateDivider: true,
      dateLabel: date,
    );
  }
}

class CatalogServiceItem {
  final String id;
  final String title;
  final String price;
  final String description;
  final String icon;

  const CatalogServiceItem({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.icon,
  });
}

class CustomerChatProfile {
  final String name;
  final ChannelType platform;
  final String avatarPath;
  final String location;
  final String customerId;

  const CustomerChatProfile({
    required this.name,
    required this.platform,
    required this.avatarPath,
    required this.location,
    required this.customerId,
  });
}
