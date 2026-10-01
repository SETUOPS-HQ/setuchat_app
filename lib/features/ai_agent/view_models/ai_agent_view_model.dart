import 'package:flutter/material.dart';
import '../models/knowledge_source.dart';

class AiAgentViewModel extends ChangeNotifier {
  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  String _agentName = 'Assistant1';
  String get agentName => _agentName;
  String get assistantName => _agentName;
  String get assistantInitial =>
      _agentName.trim().isNotEmpty ? _agentName.trim()[0].toUpperCase() : 'A';

  String _toneOfVoice = 'Professional';
  String get toneOfVoice => _toneOfVoice;

  String _primaryLanguage = 'বাংলা (Bangla) - Default';
  String get primaryLanguage => _primaryLanguage;

  String _welcomeGreeting =
      'Hello! Welcome to our store. How can I help you today?';
  String get welcomeGreeting => _welcomeGreeting;

  String _storeRulesInstructions =
      '## Identity & Persona\n'
      'You are softvence\'s official customer support representative — a polite, warm, and helpful human expert. Keep responses short, clear, and mobile-friendly (typically 1-3 sentences). Ask clarifying questions to guide the customer. Use easy conversational words in both Bangla and English. Answer with full conversational context like an experienced human support agent. DO NOT initiate with religious salam unless the customer greets with salam first. Provide direct, accurate product, ordering, and delivery assistance.\n\n'
      '## Strict Language & Persona Policy\n'
      '- ZERO BANGLISH (STRICT): NEVER reply in Banglish (English letters for Bengali words). Under no circumstance output Romanized Bengali.';
  String get storeRulesInstructions => _storeRulesInstructions;

  // Human Handover Triggers
  bool _askHumanSupportEnabled = true;
  bool get askHumanSupportEnabled => _askHumanSupportEnabled;

  bool _complaintRefundEnabled = true;
  bool get complaintRefundEnabled => _complaintRefundEnabled;

  String _additionalConditions = '';
  String get additionalConditions => _additionalConditions;

  String _handoverMessage = 'Just a moment, getting a human for you...';
  String get handoverMessage => _handoverMessage;

  // Outside Business Hours Automation
  bool _outsideHoursAutomationEnabled = true;
  bool get outsideHoursAutomationEnabled => _outsideHoursAutomationEnabled;

  String _businessHoursStart = '09:00 AM';
  String get businessHoursStart => _businessHoursStart;

  String _businessHoursEnd = '10:00 PM';
  String get businessHoursEnd => _businessHoursEnd;

  String _awayMessage =
      'Thank you for your message! Our support team is currently busy or outside business hours. We will reply to you very shortly.';
  String get awayMessage => _awayMessage;

  bool _isSaving = false;
  bool get isSaving => _isSaving;

  final List<KnowledgeSource> _sources = [];
  List<KnowledgeSource> get sources => List.unmodifiable(_sources);

  void setTab(int index) {
    if (_selectedTabIndex != index) {
      _selectedTabIndex = index;
      notifyListeners();
    }
  }

  void updateAgentName(String name) {
    _agentName = name;
    notifyListeners();
  }

  void updateTone(String tone) {
    _toneOfVoice = tone;
    notifyListeners();
  }

  void updateLanguage(String lang) {
    _primaryLanguage = lang;
    notifyListeners();
  }

  void updateGreeting(String greeting) {
    _welcomeGreeting = greeting;
    notifyListeners();
  }

  void updateStoreRules(String rules) {
    _storeRulesInstructions = rules;
    notifyListeners();
  }

  void addWebsiteSource({required String url, String? title}) {
    final cleanUrl = url.trim();
    if (cleanUrl.isEmpty) return;

    final displayTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : _extractDomain(cleanUrl);

    final newSource = KnowledgeSource(
      id: 'web_${DateTime.now().millisecondsSinceEpoch}',
      type: KnowledgeSourceType.website,
      title: displayTitle,
      subtitle: cleanUrl,
      status: 'Synced',
      createdAt: DateTime.now(),
    );

    _sources.insert(0, newSource);
    notifyListeners();
  }

  void addFileSource({
    required String fileName,
    String? title,
    String fileSize = '1.2 MB',
  }) {
    final cleanFileName = fileName.trim();
    if (cleanFileName.isEmpty) return;

    final displayTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : cleanFileName;

    final extension = cleanFileName.contains('.')
        ? cleanFileName.split('.').last.toUpperCase()
        : 'DOC';

    final newSource = KnowledgeSource(
      id: 'file_${DateTime.now().millisecondsSinceEpoch}',
      type: KnowledgeSourceType.file,
      title: displayTitle,
      subtitle: '$fileSize • $extension',
      status: 'Synced',
      createdAt: DateTime.now(),
    );

    _sources.insert(0, newSource);
    notifyListeners();
  }

  void removeSource(String id) {
    _sources.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void toggleAskHumanSupport([bool? value]) {
    _askHumanSupportEnabled = value ?? !_askHumanSupportEnabled;
    notifyListeners();
  }

  void toggleComplaintRefund([bool? value]) {
    _complaintRefundEnabled = value ?? !_complaintRefundEnabled;
    notifyListeners();
  }

  void updateAdditionalConditions(String conditions) {
    _additionalConditions = conditions;
    notifyListeners();
  }

  void updateHandoverMessage(String message) {
    _handoverMessage = message;
    notifyListeners();
  }

  void toggleOutsideHoursAutomation([bool? value]) {
    _outsideHoursAutomationEnabled = value ?? !_outsideHoursAutomationEnabled;
    notifyListeners();
  }

  void updateBusinessHoursStart(String time) {
    _businessHoursStart = time;
    notifyListeners();
  }

  void updateBusinessHoursEnd(String time) {
    _businessHoursEnd = time;
    notifyListeners();
  }

  void updateAwayMessage(String message) {
    _awayMessage = message;
    notifyListeners();
  }

  Future<bool> saveHumanHandoverSettings({
    bool? askHumanSupport,
    bool? complaintRefund,
    String? additionalConditions,
    String? handoverMessage,
    bool? outsideHoursAutomation,
    String? businessHoursStart,
    String? businessHoursEnd,
    String? awayMessage,
  }) async {
    _isSaving = true;
    notifyListeners();

    if (askHumanSupport != null) _askHumanSupportEnabled = askHumanSupport;
    if (complaintRefund != null) _complaintRefundEnabled = complaintRefund;
    if (additionalConditions != null) _additionalConditions = additionalConditions;
    if (handoverMessage != null) _handoverMessage = handoverMessage;
    if (outsideHoursAutomation != null) _outsideHoursAutomationEnabled = outsideHoursAutomation;
    if (businessHoursStart != null) _businessHoursStart = businessHoursStart;
    if (businessHoursEnd != null) _businessHoursEnd = businessHoursEnd;
    if (awayMessage != null) _awayMessage = awayMessage;

    await Future.delayed(const Duration(milliseconds: 600));

    _isSaving = false;
    notifyListeners();
    return true;
  }

  Future<bool> saveChanges({
    String? name,
    String? tone,
    String? language,
    String? greeting,
    String? storeRules,
  }) async {
    _isSaving = true;
    notifyListeners();

    if (name != null) _agentName = name.trim().isEmpty ? 'Assistant1' : name.trim();
    if (tone != null) _toneOfVoice = tone;
    if (language != null) _primaryLanguage = language;
    if (greeting != null) _welcomeGreeting = greeting;
    if (storeRules != null) _storeRulesInstructions = storeRules;

    await Future.delayed(const Duration(milliseconds: 600));

    _isSaving = false;
    notifyListeners();
    return true;
  }

  String _extractDomain(String url) {
    try {
      final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
      return uri.host.isNotEmpty ? uri.host : url;
    } catch (_) {
      return url;
    }
  }
}
