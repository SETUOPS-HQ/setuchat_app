import 'package:flutter/material.dart';
import '../../../../core/base/base_view_model.dart';
import '../../../../gen/assets.gen.dart';
import '../../inbox/models/inbox_conversation_model.dart';
import '../models/chat_message_model.dart';

class ChatViewModel extends BaseViewModel {
  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  late CustomerChatProfile customerProfile;

  bool _isAiMode = false;
  bool get isAiMode => _isAiMode;

  bool _isClosed = false;
  bool get isClosed => _isClosed;

  bool _isAppointment = false;
  bool get isAppointment => _isAppointment;

  void setAppointmentMode(bool value) {
    _isAppointment = value;
    notifyListeners();
  }

  bool _showAiSuggestions = false;
  bool get showAiSuggestions => _showAiSuggestions;

  bool _showQuickReplies = false;
  bool get showQuickReplies => _showQuickReplies;

  String _assignedAgent = 'Unassigned';
  String get assignedAgent => _assignedAgent;

  final List<String> currentTags = ['VIP Customer', 'Pending Inquiry', 'Facebook Lead'];

  final List<String> aiSuggestions = [
    'Could you please specify the paper size (A4 / Legal)?',
    'We offer 70 GSM and 80 GSM paper packages.',
    'Let me connect you directly with our sales team.',
    'Our delivery usually takes 2-3 business days in Dhaka.',
  ];

  final List<String> quickReplies = [
    '/hello - Hello! How may I assist you today?',
    '/pricing - Our standard paper bundle starts from 450 BDT.',
    '/delivery - Delivery inside Dhaka takes 24-48 hours.',
    '/support - A human representative is now reviewing your request.',
    '/thanks - Thank you for reaching out to SetuChat!',
  ];

  final List<CatalogServiceItem> catalogServices = const [
    CatalogServiceItem(
      id: 'srv_1',
      title: 'Premium A4 Paper Ream (500 Sheets)',
      price: '480 BDT',
      description: '80 GSM bright white photocopy and printing paper.',
      icon: '📄',
    ),
    CatalogServiceItem(
      id: 'srv_2',
      title: 'Legal Size Document Paper (500 Sheets)',
      price: '580 BDT',
      description: 'High quality official bond paper for legal use.',
      icon: '📑',
    ),
    CatalogServiceItem(
      id: 'srv_3',
      title: 'Express Same-Day Delivery Service',
      price: '120 BDT',
      description: 'Guaranteed delivery within Dhaka city within 6 hours.',
      icon: '🚀',
    ),
  ];

  final List<String> availableAgents = const [
    'Assign to Me (Faiaz Hasan)',
    'Rahim Ahmed (Support Lead)',
    'Sumaiya Akter (Sales Specialist)',
    'Tanvir Hossain (AI Ops)',
  ];

  final List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => List.unmodifiable(_messages);

  ChatViewModel({CustomerChatProfile? profile}) {
    customerProfile = profile ??
        CustomerChatProfile(
          name: 'Faiaz Hasan',
          platform: ChannelType.facebook,
          avatarPath: Assets.images.user.path,
          location: 'Mirpur 1, Dhaka',
          customerId: '39124231470523686',
        );

    _initSampleMessages();

    textController.addListener(() {
      final text = textController.text;
      if (text.startsWith('/') && !_showQuickReplies) {
        _showQuickReplies = true;
        notifyListeners();
      } else if (!text.startsWith('/') && _showQuickReplies) {
        _showQuickReplies = false;
        notifyListeners();
      }
    });
  }

  void _initSampleMessages() {
    _messages.clear();
    _messages.addAll([
      ChatMessage.dateDivider('TUE 29 SEPT'),
      const ChatMessage(
        id: 'msg_1',
        senderType: MessageSenderType.agent,
        text:
            'Could you please clarify what kind of "paper" you are referring to? Are you interested in a research paper, a document, or something else?',
        time: '13:30',
        status: MessageDeliveryStatus.read,
      ),
      const ChatMessage(
        id: 'msg_2',
        senderType: MessageSenderType.agent,
        text: 'hello sir',
        time: '23:07',
        status: MessageDeliveryStatus.read,
      ),
      ChatMessage.dateDivider('TODAY'),
      ChatMessage(
        id: 'msg_3',
        senderType: MessageSenderType.customer,
        text: 'hello',
        time: '12:46',
        status: MessageDeliveryStatus.read,
        avatarPath: customerProfile.avatarPath,
      ),
      const ChatMessage(
        id: 'msg_4',
        senderType: MessageSenderType.aiCopilot,
        text: 'Just a moment, getting a human for you...',
        time: '12:46',
        status: MessageDeliveryStatus.read,
        escalationTag: 'Escalation',
      ),
    ]);
  }

  void toggleAiMode() {
    _isAiMode = !_isAiMode;
    notifyListeners();
  }

  void acceptChatAndTakeOver() {
    _isAiMode = false;
    final now = DateTime.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    _messages.add(
      ChatMessage(
        id: 'msg_takeover_${now.millisecondsSinceEpoch}',
        senderType: MessageSenderType.agent,
        text: 'Human agent accepted the chat and took over from AI.',
        time: timeStr,
        status: MessageDeliveryStatus.read,
      ),
    );
    notifyListeners();
    _scrollToBottom();
  }

  void closeConversation() {
    _isClosed = true;
    _messages.add(
      const ChatMessage(
        id: 'msg_closed',
        senderType: MessageSenderType.agent,
        text: 'Conversation marked as resolved and closed.',
        time: 'Just now',
        status: MessageDeliveryStatus.sent,
      ),
    );
    notifyListeners();
    _scrollToBottom();
  }

  void reopenConversation() {
    _isClosed = false;
    final now = DateTime.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    _messages.add(
      ChatMessage(
        id: 'msg_reopened_${now.millisecondsSinceEpoch}',
        senderType: MessageSenderType.agent,
        text: 'Conversation reopened. You can now reply to this customer.',
        time: timeStr,
        status: MessageDeliveryStatus.read,
      ),
    );
    notifyListeners();
    _scrollToBottom();
  }

  void toggleCloseConversation() {
    if (_isClosed) {
      reopenConversation();
    } else {
      closeConversation();
    }
  }

  void toggleAiSuggestions() {
    _showAiSuggestions = !_showAiSuggestions;
    notifyListeners();
  }

  void sendMessage([String? customText]) {
    final text = customText ?? textController.text.trim();
    if (text.isEmpty) return;

    final now = DateTime.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    _messages.add(
      ChatMessage(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderType:
            _isAiMode ? MessageSenderType.aiCopilot : MessageSenderType.agent,
        text: text,
        time: timeStr,
        status: MessageDeliveryStatus.sent,
        escalationTag: _isAiMode ? 'AI Copilot' : null,
      ),
    );

    if (customText == null) {
      textController.clear();
      _showQuickReplies = false;
    }

    notifyListeners();
    _scrollToBottom();
  }

  void sendAiSuggestion(String suggestion) {
    sendMessage(suggestion);
    _showAiSuggestions = false;
    notifyListeners();
  }

  void sendCatalogService(CatalogServiceItem service) {
    final serviceText =
        '📦 Service Recommendation:\n${service.title}\n💰 Price: ${service.price}\n${service.description}';
    sendMessage(serviceText);
  }

  void polishMessageWithAi() {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    // AI polish transformation
    String polished;
    if (text.toLowerCase().contains('hello') || text.toLowerCase().contains('hi')) {
      polished =
          'Hello $text! Thank you for reaching out to us. How can I assist you today?';
    } else {
      polished =
          'Thank you for your inquiry regarding $text. We are pleased to assist you with the best available options.';
    }

    textController.text = polished;
    textController.selection = TextSelection.fromPosition(
      TextPosition(offset: polished.length),
    );
    notifyListeners();
  }

  void selectQuickReply(String reply) {
    // Extract actual message after "- "
    final parts = reply.split(' - ');
    final cleanText = parts.length > 1 ? parts[1] : reply;
    textController.text = cleanText;
    textController.selection = TextSelection.fromPosition(
      TextPosition(offset: cleanText.length),
    );
    _showQuickReplies = false;
    notifyListeners();
  }

  void assignAgent(String agentName) {
    _assignedAgent = agentName;
    notifyListeners();
  }

  void addTag(String tag) {
    if (!currentTags.contains(tag) && tag.trim().isNotEmpty) {
      currentTags.add(tag.trim());
      notifyListeners();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    textController.dispose();
    scrollController.dispose();
    super.dispose();
  }
}
