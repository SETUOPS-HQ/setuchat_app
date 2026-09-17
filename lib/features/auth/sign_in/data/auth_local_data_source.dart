import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../constants/app_constants.dart';

abstract class AuthLocalDataSource {
  Future<void> initializeDeviceAndSession();
  Future<void> saveSession({
    required String token,
    String? userId,
    String? role,
  });
  Future<void> clearSession();
  String? getAccessToken();
  bool isLoggedIn();
  String? getUserId();
  String? getDeviceId();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final GetStorage _storage;

  AuthLocalDataSourceImpl({required GetStorage storage}) : _storage = storage;

  @override
  Future<void> initializeDeviceAndSession() async {
    await _storage.writeIfNull(kKeyIsLoggedIn, false);
    await _storage.writeIfNull(kKeyIsFirstTime, true);

    try {
      final deviceInfo = DeviceInfoPlugin();
      if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        await _storage.writeIfNull(kKeyDeviceID, iosInfo.identifierForVendor);
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        await _storage.writeIfNull(kKeyDeviceID, androidInfo.id);
      }
    } catch (_) {
      // Graceful fallback if device info plugin is unavailable
    }
  }

  @override
  Future<void> saveSession({
    required String token,
    String? userId,
    String? role,
  }) async {
    await _storage.write(kKeyAccessToken, token);
    await _storage.write(kKeyIsLoggedIn, true);
    if (userId != null) {
      await _storage.write(kKeyUserId, userId);
    }
    if (role != null) {
      await _storage.write(KKeyroleSelected, role);
    }
  }

  @override
  Future<void> clearSession() async {
    await _storage.write(kKeyIsLoggedIn, false);
    await _storage.remove(kKeyAccessToken);
    await _storage.remove(kKeyUserId);
  }

  @override
  String? getAccessToken() {
    return _storage.read(kKeyAccessToken);
  }

  @override
  bool isLoggedIn() {
    return _storage.read(kKeyIsLoggedIn) ?? false;
  }

  @override
  String? getUserId() {
    return _storage.read(kKeyUserId);
  }

  @override
  String? getDeviceId() {
    return _storage.read(kKeyDeviceID);
  }
}
