import 'package:flutter/foundation.dart';
import '../models/channel_models.dart';

class ChannelIntegrationsViewModel extends ChangeNotifier {
  final List<ConnectedAccount> _connectedAccounts = [
    const ConnectedAccount(
      id: 'fb_1',
      name: 'Research Mentor BD',
      platform: 'Facebook',
      accountId: '1303081059547497',
      isAiOn: true,
      isVerified: true,
    ),
  ];

  bool _isMessengerConnected = true;
  String _connectedMessengerPage = 'Research Mentor BD';
  bool _isInstagramConnected = false;
  bool _isWhatsAppConnected = false;
  bool _isWebChatConnected = false;

  final String _callbackUrl =
      'https://setuchat.onrender.com/api/v1/meta/webhook';
  final String _verifyToken = 'setuchat_verify_token';

  bool _isPingingWebhook = false;
  String? _pingResult;
  bool _isResettingPermissions = false;

  List<ConnectedAccount> get connectedAccounts =>
      List.unmodifiable(_connectedAccounts);

  bool get isMessengerConnected => _isMessengerConnected;
  String get connectedMessengerPage => _connectedMessengerPage;
  bool get isInstagramConnected => _isInstagramConnected;
  bool get isWhatsAppConnected => _isWhatsAppConnected;
  bool get isWebChatConnected => _isWebChatConnected;

  String get callbackUrl => _callbackUrl;
  String get verifyToken => _verifyToken;
  bool get isPingingWebhook => _isPingingWebhook;
  String? get pingResult => _pingResult;
  bool get isResettingPermissions => _isResettingPermissions;

  void toggleAi(String id) {
    final index = _connectedAccounts.indexWhere((acc) => acc.id == id);
    if (index != -1) {
      final current = _connectedAccounts[index];
      _connectedAccounts[index] = current.copyWith(isAiOn: !current.isAiOn);
      notifyListeners();
    }
  }

  void disconnectAccount(String id) {
    _connectedAccounts.removeWhere((acc) => acc.id == id);
    if (id == 'fb_1') {
      _isMessengerConnected = false;
      _connectedMessengerPage = '';
    }
    notifyListeners();
  }

  void addConnectedAccount(ConnectedAccount account) {
    _connectedAccounts.add(account);
    if (account.platform == 'Facebook') {
      _isMessengerConnected = true;
      _connectedMessengerPage = account.name;
    } else if (account.platform == 'Instagram') {
      _isInstagramConnected = true;
    } else if (account.platform == 'WhatsApp') {
      _isWhatsAppConnected = true;
    } else if (account.platform == 'WebChat') {
      _isWebChatConnected = true;
    }
    notifyListeners();
  }

  Future<void> connectChannel1Click(ChannelType type) async {
    await Future.delayed(const Duration(milliseconds: 600));
    switch (type) {
      case ChannelType.messenger:
        _isMessengerConnected = true;
        _connectedMessengerPage = 'Research Mentor BD';
        if (!_connectedAccounts.any((a) => a.platform == 'Facebook')) {
          _connectedAccounts.add(
            const ConnectedAccount(
              id: 'fb_1',
              name: 'Research Mentor BD',
              platform: 'Facebook',
              accountId: '1303081059547497',
              isAiOn: true,
              isVerified: true,
            ),
          );
        }
        break;
      case ChannelType.instagram:
        _isInstagramConnected = true;
        if (!_connectedAccounts.any((a) => a.platform == 'Instagram')) {
          _connectedAccounts.add(
            const ConnectedAccount(
              id: 'ig_1',
              name: 'Research Mentor BD Official',
              platform: 'Instagram',
              accountId: '17841405392817429',
              isAiOn: true,
              isVerified: true,
            ),
          );
        }
        break;
      case ChannelType.whatsapp:
        _isWhatsAppConnected = true;
        if (!_connectedAccounts.any((a) => a.platform == 'WhatsApp')) {
          _connectedAccounts.add(
            const ConnectedAccount(
              id: 'wa_1',
              name: 'SetuChat Business Hotline',
              platform: 'WhatsApp',
              accountId: '109283746192834',
              isAiOn: true,
              isVerified: true,
            ),
          );
        }
        break;
      case ChannelType.webchat:
        _isWebChatConnected = true;
        break;
    }
    notifyListeners();
  }

  Future<void> pingWebhook() async {
    _isPingingWebhook = true;
    _pingResult = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 750));
    _isPingingWebhook = false;
    _pingResult = 'Webhook 200 OK • Response: 142ms';
    notifyListeners();
  }

  Future<void> resetFacebookPermissions() async {
    _isResettingPermissions = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 650));
    _isResettingPermissions = false;
    notifyListeners();
  }

  void saveManualToken({
    required ChannelType type,
    required String token,
    String? pageName,
  }) {
    switch (type) {
      case ChannelType.messenger:
        _isMessengerConnected = true;
        _connectedMessengerPage = pageName ?? 'Manual FB Page';
        _connectedAccounts.add(
          ConnectedAccount(
            id: 'fb_${DateTime.now().millisecondsSinceEpoch}',
            name: pageName ?? 'Manual FB Page',
            platform: 'Facebook',
            accountId: '${DateTime.now().millisecondsSinceEpoch}',
            isAiOn: true,
            isVerified: true,
          ),
        );
        break;
      case ChannelType.instagram:
        _isInstagramConnected = true;
        _connectedAccounts.add(
          ConnectedAccount(
            id: 'ig_${DateTime.now().millisecondsSinceEpoch}',
            name: pageName ?? 'Manual IG Account',
            platform: 'Instagram',
            accountId: '${DateTime.now().millisecondsSinceEpoch}',
            isAiOn: true,
            isVerified: true,
          ),
        );
        break;
      case ChannelType.whatsapp:
        _isWhatsAppConnected = true;
        _connectedAccounts.add(
          ConnectedAccount(
            id: 'wa_${DateTime.now().millisecondsSinceEpoch}',
            name: pageName ?? 'Manual WA Number',
            platform: 'WhatsApp',
            accountId: '${DateTime.now().millisecondsSinceEpoch}',
            isAiOn: true,
            isVerified: true,
          ),
        );
        break;
      case ChannelType.webchat:
        _isWebChatConnected = true;
        break;
    }
    notifyListeners();
  }
}
