import 'package:flutter/material.dart';

class AutomationWorkflowsViewModel extends ChangeNotifier {
  // 1. AI Intelligence & Tone
  bool _emotionalSentimentMemory = false;
  bool _automatedGratitudeResponses = false;
  int _maxConcurrentActiveChats = 10;

  // 2. Inactivity & Queue Automation
  int _autoCloseInactiveConversationsMins = 60;
  int _unassignedEscalationRebroadcastMins = 5;

  // 3. Facebook & Instagram Comment Automation
  bool _publicCommentAutoReply = false;
  String _publicReplyTemplate =
      'Hi {name}! We have sent you the details and pricing in your inbox. Please check your message request!';
  bool _privateMessengerDmAutoDispatch = false;
  String _privateDmMessageTemplate =
      "Hello {name}! Thanks for your comment on {brand}. How can we assist you with this product? If you'd like to place an order, just reply here with your name, phone, and delivery address!";

  // 4. Away & After-Hours Auto-Reply
  bool _enableAwayAutoReply = false;
  String _awayMessageTemplate =
      'Thank you for your message! Our support team is currently busy or outside business hours. We will reply to you very shortly.';

  bool _isSaving = false;

  // Getters
  bool get emotionalSentimentMemory => _emotionalSentimentMemory;
  bool get automatedGratitudeResponses => _automatedGratitudeResponses;
  int get maxConcurrentActiveChats => _maxConcurrentActiveChats;

  int get autoCloseInactiveConversationsMins =>
      _autoCloseInactiveConversationsMins;
  int get unassignedEscalationRebroadcastMins =>
      _unassignedEscalationRebroadcastMins;

  bool get publicCommentAutoReply => _publicCommentAutoReply;
  String get publicReplyTemplate => _publicReplyTemplate;
  bool get privateMessengerDmAutoDispatch => _privateMessengerDmAutoDispatch;
  String get privateDmMessageTemplate => _privateDmMessageTemplate;

  bool get enableAwayAutoReply => _enableAwayAutoReply;
  String get awayMessageTemplate => _awayMessageTemplate;
  bool get isSaving => _isSaving;

  // Setters & Actions
  void setEmotionalSentimentMemory(bool value) {
    _emotionalSentimentMemory = value;
    notifyListeners();
  }

  void setAutomatedGratitudeResponses(bool value) {
    _automatedGratitudeResponses = value;
    notifyListeners();
  }

  void setMaxConcurrentActiveChats(int value) {
    _maxConcurrentActiveChats = value;
    notifyListeners();
  }

  void setAutoCloseInactiveConversationsMins(int value) {
    _autoCloseInactiveConversationsMins = value;
    notifyListeners();
  }

  void setUnassignedEscalationRebroadcastMins(int value) {
    _unassignedEscalationRebroadcastMins = value;
    notifyListeners();
  }

  void setPublicCommentAutoReply(bool value) {
    _publicCommentAutoReply = value;
    notifyListeners();
  }

  void setPublicReplyTemplate(String value) {
    _publicReplyTemplate = value;
    notifyListeners();
  }

  void setPrivateMessengerDmAutoDispatch(bool value) {
    _privateMessengerDmAutoDispatch = value;
    notifyListeners();
  }

  void setPrivateDmMessageTemplate(String value) {
    _privateDmMessageTemplate = value;
    notifyListeners();
  }

  void setEnableAwayAutoReply(bool value) {
    _enableAwayAutoReply = value;
    notifyListeners();
  }

  void setAwayMessageTemplate(String value) {
    _awayMessageTemplate = value;
    notifyListeners();
  }

  Future<void> saveSettings() async {
    _isSaving = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));
    _isSaving = false;
    notifyListeners();
  }
}
