import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';
import '../models/api/auth_models.dart';
import '../utils/app_logger.dart';
import '../config/api_config.dart';
import 'api_providers.dart';

/// Legacy Firebase Auth Service Provider
final authServiceProvider = Provider<AuthService>((ref) => AuthService());

/// Auth State Controller (API mode)
class AuthStateController extends StateNotifier<AsyncValue<UserModel?>> {
  final Ref _ref;
  final StreamController<UserModel?> _authStateController =
      StreamController<UserModel?>.broadcast();

  AuthStateController(this._ref) : super(const AsyncValue.loading()) {
    _checkAuth();
  }

  Stream<UserModel?> get authStateChanges => _authStateController.stream;

  /// Check initial auth state
  Future<void> _checkAuth() async {
    try {
      final authRepo = _ref.read(authRepositoryProvider);
      final currentUser = await authRepo.getCurrentUser();

      if (currentUser != null) {
        final userModel = _mapToUserModel(currentUser);
        state = AsyncValue.data(userModel);
        _authStateController.add(userModel);
      } else {
        state = const AsyncValue.data(null);
        _authStateController.add(null);
      }
    } catch (e) {
      AppLogger.error('Check auth failed', 'AuthProvider', e);
      state = const AsyncValue.data(null);
      _authStateController.add(null);
    }
  }

  /// Login
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final authRepo = _ref.read(authRepositoryProvider);
      final authUser = await authRepo.login(email, password);

      final userModel = _mapToUserModel(authUser);
      state = AsyncValue.data(userModel);
      _authStateController.add(userModel);

      AppLogger.success('Login successful: ${userModel.name}', 'AuthProvider');
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      AppLogger.error('Login failed', 'AuthProvider', e);
      rethrow;
    }
  }

  /// Register
  Future<void> register(
      String name, String email, String password, String role) async {
    state = const AsyncValue.loading();
    try {
      final authRepo = _ref.read(authRepositoryProvider);
      final authUser =
          await authRepo.register(name, email, password, role: role);

      if (authUser != null) {
        final userModel = _mapToUserModel(authUser);
        state = AsyncValue.data(userModel);
        _authStateController.add(userModel);
        AppLogger.success(
            'Registration successful: ${userModel.name}', 'AuthProvider');
      } else {
        throw Exception('Registration returned null');
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      AppLogger.error('Registration failed', 'AuthProvider', e);
      rethrow;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      final authRepo = _ref.read(authRepositoryProvider);
      await authRepo.logout();

      state = const AsyncValue.data(null);
      _authStateController.add(null);
      AppLogger.success('Logout successful', 'AuthProvider');
    } catch (e) {
      AppLogger.error('Logout failed', 'AuthProvider', e);
      // Force logout on error
      state = const AsyncValue.data(null);
      _authStateController.add(null);
    }
  }

  /// Map API AuthUser to existing UserModel
  UserModel _mapToUserModel(AuthUser authUser) {
    return UserModel(
      uid: authUser.id.toString(),
      name: authUser.name,
      email: authUser.email,
      role: authUser.role,
    );
  }

  @override
  void dispose() {
    _authStateController.close();
    super.dispose();
  }
}

/// Provider for API Auth State Controller
final sessionProvider =
    StateNotifierProvider<AuthStateController, AsyncValue<UserModel?>>((ref) {
  return AuthStateController(ref);
});

/// Auth State Stream Provider (Compatibility Layer)
/// This provider switches between Firebase and API based on config
final authStateProvider = StreamProvider<UserModel?>((ref) {
  if (ApiConfig.useApiBackend) {
    // API Implementation
    final session = ref.watch(sessionProvider.notifier);
    return session.authStateChanges;
  } else {
    // Firebase Implementation (Legacy)
    final authService = ref.watch(authServiceProvider);
    return authService.authStateChanges.asyncMap((user) async {
      if (user != null) {
        AppLogger.auth('User auth state changed - ${user.uid}');
        try {
          final userData = await authService.getUserData(user.uid);
          AppLogger.success('User data retrieved - ${userData?.name}', 'Auth');
          return userData;
        } catch (e) {
          AppLogger.error('Error getting user data', 'Auth', e);
          return null;
        }
      }
      AppLogger.info('User is null (logged out)', 'Auth');
      return null;
    });
  }
});

/// Current User Provider
final currentUserProvider = Provider<UserModel?>((ref) {
  final authState = ref.watch(authStateProvider);
  return authState.value;
});

/// Unified Auth Controller
/// Use this in UI to perform auth actions without worrying about the backend
final authControllerProvider = Provider((ref) => UnifiedAuthController(ref));

class UnifiedAuthController {
  final Ref _ref;

  UnifiedAuthController(this._ref);

  Future<void> login(String email, String password) async {
    if (ApiConfig.useApiBackend) {
      await _ref.read(sessionProvider.notifier).login(email, password);
    } else {
      await _ref.read(authServiceProvider).login(email, password);
    }
  }

  Future<void> register(
      String name, String email, String password, String role) async {
    if (ApiConfig.useApiBackend) {
      await _ref
          .read(sessionProvider.notifier)
          .register(name, email, password, role);
    } else {
      await _ref
          .read(authServiceProvider)
          .register(email, password, name, role);
    }
  }

  Future<void> logout() async {
    if (ApiConfig.useApiBackend) {
      await _ref.read(sessionProvider.notifier).logout();
    } else {
      await _ref.read(authServiceProvider).logout();
    }
  }
}
