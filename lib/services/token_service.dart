import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_logger.dart';

/// Token Service
/// Manages secure storage and retrieval of authentication tokens
class TokenService {
  // Singleton instance
  static final TokenService _instance = TokenService._internal();
  factory TokenService() => _instance;
  TokenService._internal();

  // Secure storage instance
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );

  // Storage keys
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  static const String _userEmailKey = 'user_email';
  static const String _userNameKey = 'user_name';
  static const String _userRoleKey = 'user_role';

  /// Save authentication token
  Future<void> saveToken(String token) async {
    try {
      await _storage.write(key: _tokenKey, value: token);
      AppLogger.success('Token saved successfully', 'TokenService');
    } catch (e) {
      AppLogger.error('Failed to save token', 'TokenService', e);
      rethrow;
    }
  }

  /// Get authentication token
  Future<String?> getToken() async {
    try {
      final token = await _storage.read(key: _tokenKey);
      if (token != null) {
        AppLogger.debug('Token retrieved from storage', 'TokenService');
      }
      return token;
    } catch (e) {
      AppLogger.error('Failed to get token', 'TokenService', e);
      return null;
    }
  }

  /// Delete authentication token
  Future<void> deleteToken() async {
    try {
      await _storage.delete(key: _tokenKey);
      AppLogger.success('Token deleted successfully', 'TokenService');
    } catch (e) {
      AppLogger.error('Failed to delete token', 'TokenService', e);
      rethrow;
    }
  }

  /// Check if token exists
  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Save user data
  Future<void> saveUserData({
    required String userId,
    required String email,
    required String name,
    required String role,
  }) async {
    try {
      await Future.wait([
        _storage.write(key: _userIdKey, value: userId),
        _storage.write(key: _userEmailKey, value: email),
        _storage.write(key: _userNameKey, value: name),
        _storage.write(key: _userRoleKey, value: role),
      ]);
      AppLogger.success('User data saved successfully', 'TokenService');
    } catch (e) {
      AppLogger.error('Failed to save user data', 'TokenService', e);
      rethrow;
    }
  }

  /// Get user ID
  Future<String?> getUserId() async {
    try {
      return await _storage.read(key: _userIdKey);
    } catch (e) {
      AppLogger.error('Failed to get user ID', 'TokenService', e);
      return null;
    }
  }

  /// Get user email
  Future<String?> getUserEmail() async {
    try {
      return await _storage.read(key: _userEmailKey);
    } catch (e) {
      AppLogger.error('Failed to get user email', 'TokenService', e);
      return null;
    }
  }

  /// Get user name
  Future<String?> getUserName() async {
    try {
      return await _storage.read(key: _userNameKey);
    } catch (e) {
      AppLogger.error('Failed to get user name', 'TokenService', e);
      return null;
    }
  }

  /// Get user role
  Future<String?> getUserRole() async {
    try {
      return await _storage.read(key: _userRoleKey);
    } catch (e) {
      AppLogger.error('Failed to get user role', 'TokenService', e);
      return null;
    }
  }

  /// Clear all stored data (logout)
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      AppLogger.success('All stored data cleared', 'TokenService');
    } catch (e) {
      AppLogger.error('Failed to clear stored data', 'TokenService', e);
      rethrow;
    }
  }

  /// Get all user data at once
  Future<Map<String, String?>> getAllUserData() async {
    try {
      final results = await Future.wait([
        getUserId(),
        getUserEmail(),
        getUserName(),
        getUserRole(),
      ]);

      return {
        'userId': results[0],
        'email': results[1],
        'name': results[2],
        'role': results[3],
      };
    } catch (e) {
      AppLogger.error('Failed to get all user data', 'TokenService', e);
      return {};
    }
  }

  /// Check if user is authenticated (has token and user data)
  Future<bool> isAuthenticated() async {
    final hasToken = await this.hasToken();
    final userId = await getUserId();
    return hasToken && userId != null && userId.isNotEmpty;
  }
}
