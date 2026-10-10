import 'package:flutter/foundation.dart';
import '../models/courier_models.dart';

class CourierIntegrationsViewModel extends ChangeNotifier {
  CourierProvider _defaultCourier = CourierProvider.steadfast;

  String _zone1Name = 'Inside Dhaka';
  String _zone1Rate = '70';
  String _zone2Name = 'Outside Dhaka';
  String _zone2Rate = '130';

  bool _isSteadfastConfigured = false;
  bool _isPathaoConfigured = false;
  bool _isRedxConfigured = true;

  String _steadfastKey = '';
  String _pathaoClientId = '';
  String _redxToken = 'redx_live_sec_89234190';

  final Set<CourierProvider> _testingCouriers = {};

  CourierProvider get defaultCourier => _defaultCourier;

  String get zone1Name => _zone1Name;
  String get zone1Rate => _zone1Rate;
  String get zone2Name => _zone2Name;
  String get zone2Rate => _zone2Rate;

  bool get isSteadfastConfigured => _isSteadfastConfigured;
  bool get isPathaoConfigured => _isPathaoConfigured;
  bool get isRedxConfigured => _isRedxConfigured;

  String get steadfastKey => _steadfastKey;
  String get pathaoClientId => _pathaoClientId;
  String get redxToken => _redxToken;

  int get activeCouriersCount {
    int count = 0;
    if (_isSteadfastConfigured) count++;
    if (_isPathaoConfigured) count++;
    if (_isRedxConfigured) count++;
    return count;
  }

  bool isTesting(CourierProvider provider) =>
      _testingCouriers.contains(provider);

  void setDefaultCourier(CourierProvider provider) {
    _defaultCourier = provider;
    notifyListeners();
  }

  void updateZone1(String name, String rate) {
    _zone1Name = name;
    _zone1Rate = rate;
    notifyListeners();
  }

  void updateZone2(String name, String rate) {
    _zone2Name = name;
    _zone2Rate = rate;
    notifyListeners();
  }

  void saveSteadfastCredentials(String apiKey, String secretKey) {
    _steadfastKey = apiKey;
    _isSteadfastConfigured = true;
    notifyListeners();
  }

  void savePathaoCredentials(String clientId, String clientSecret) {
    _pathaoClientId = clientId;
    _isPathaoConfigured = true;
    notifyListeners();
  }

  void saveRedxCredentials(String token) {
    _redxToken = token;
    _isRedxConfigured = true;
    notifyListeners();
  }

  void disconnectCourier(CourierProvider provider) {
    switch (provider) {
      case CourierProvider.steadfast:
        _isSteadfastConfigured = false;
        break;
      case CourierProvider.pathao:
        _isPathaoConfigured = false;
        break;
      case CourierProvider.redx:
        _isRedxConfigured = false;
        break;
    }
    notifyListeners();
  }

  Future<bool> testConnection(CourierProvider provider) async {
    _testingCouriers.add(provider);
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 650));

    _testingCouriers.remove(provider);
    notifyListeners();
    return true;
  }
}
