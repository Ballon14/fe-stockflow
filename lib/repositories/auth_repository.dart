import '../services/api/auth_api_service.dart';
import '../models/api/auth_models.dart';
import '../services/token_service.dart';
import '../core/network/dio_client.dart';
import '../utils/app_logger.dart';

class AuthRepository {
  late AuthApiService _apiService;
  final TokenService _tokenService;

  AuthRepository({AuthApiService? apiService, TokenService? tokenService})
      : _tokenService = tokenService ?? TokenService() {
    _apiService = apiService ?? AuthApiService(DioClient.instance.dio);
  }

  /// Login user
  Future<AuthUser> login(String email, String password) async {
    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _apiService.login(request);

      if (response.success && response.data != null) {
        final authData = response.data!;

        // Save token and user data
        await _tokenService.saveToken(authData.token);
        await _tokenService.saveUserData(
          userId: authData.user.id.toString(),
          email: authData.user.email,
          name: authData.user.name,
          role: authData.user.role,
        );

        return authData.user;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      AppLogger.error('Login failed', 'AuthRepository', e);
      rethrow;
    }
  }

  /// Register user
  Future<AuthUser?> register(String name, String email, String password,
      {String? role}) async {
    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: password, // For now assuming simple registration
        role: role,
      );

      final response = await _apiService.register(request);

      if (response.success && response.data != null) {
        final authData = response.data!;

        // Save token and user data
        await _tokenService.saveToken(authData.token);
        await _tokenService.saveUserData(
          userId: authData.user.id.toString(),
          email: authData.user.email,
          name: authData.user.name,
          role: authData.user.role,
        );

        return authData.user;
      }
      return null;
    } catch (e) {
      AppLogger.error('Registration failed', 'AuthRepository', e);
      rethrow;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      // Call API to invalidate token
      if (await _tokenService.hasToken()) {
        try {
          await _apiService.logout();
        } catch (e) {
          // Ignore API error on logout (token might already be expired)
          AppLogger.warning('Logout API call failed: $e', 'AuthRepository');
        }
      }

      // Clear local storage
      await _tokenService.clearAll();
    } catch (e) {
      AppLogger.error('Logout failed', 'AuthRepository', e);
      rethrow;
    }
  }

  /// Get current user profile
  Future<AuthUser?> getCurrentUser() async {
    try {
      if (!await _tokenService.hasToken()) return null;

      return await _apiService.getCurrentUser();
    } catch (e) {
      AppLogger.error('Get current user failed', 'AuthRepository', e);
      return null;
    }
  }

  /// Update user profile
  Future<AuthUser> updateProfile(String name, String email,
      {String? password}) async {
    try {
      final request = UpdateProfileRequest(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: password,
      );

      return await _apiService.updateProfile(request);
    } catch (e) {
      AppLogger.error('Update profile failed', 'AuthRepository', e);
      rethrow;
    }
  }
}
