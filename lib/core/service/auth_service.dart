import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final secureStorage = const FlutterSecureStorage();

  Future<void> storeToken(String accessToken) async {
    try {
      await secureStorage.write(key: 'access_token', value: accessToken);
    } catch (e) {
      debugPrint('Failed to store token: $e');
      rethrow;
    }
  }

  Future<String?> getAccessToken() async {
    try {
      return await secureStorage.read(key: 'access_token');
    } catch (e) {
      debugPrint('Failed to read token: $e');
      rethrow;
    }
  }

  Future<void> removeToken() async {
    try {
      await secureStorage.delete(key: 'access_token');
    } catch (e) {
      debugPrint('Failed to remove token: $e');
      rethrow;
    }
  }
}
