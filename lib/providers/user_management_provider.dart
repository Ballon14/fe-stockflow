import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../models/api/auth_models.dart';

import 'auth_provider.dart';
import 'api_providers.dart';

// Provider for all users stream (Firebase)
final allUsersProvider = StreamProvider<List<UserModel>>((ref) {
  final authService = ref.watch(authServiceProvider);
  return authService.getAllUsers();
});

// API Users Controller
class ApiUsersController extends StateNotifier<AsyncValue<List<UserModel>>> {
  final Ref ref;

  ApiUsersController(this.ref) : super(const AsyncValue.loading()) {
    _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    try {
      state = const AsyncValue.loading();
      final repository = ref.read(usersRepositoryProvider);
      final response = await repository.getUsers(perPage: 100);

      final users = response.data
          .map((authUser) => UserModel(
                uid: authUser.id.toString(),
                name: authUser.name,
                email: authUser.email,
                role: authUser.role,
              ))
          .toList();

      state = AsyncValue.data(users);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refresh() async {
    await _fetchUsers();
  }

  Future<void> createUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final repository = ref.read(usersRepositoryProvider);
      await repository.createUser(RegisterRequest(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: password,
        role: role,
      ));
      await _fetchUsers();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUserRole(String uid, String newRole) async {
    try {
      final repository = ref.read(usersRepositoryProvider);
      final id = int.parse(uid);

      // We need to fetch the user first to get other details if UpdateProfileRequest requires them?
      // Or just send role? UpdateProfileRequest defines role as optional.
      // But we need name.
      // Ideally API should support PATCH for single field.
      // Assuming UpdateProfileRequest allows optional fields to be null/omitted if we only want to update role?
      // No, usually PUT replaces resource.
      // Let's first get the user to preserve name/email.
      final user = await repository.getUser(id);

      await repository.updateUser(
          id,
          UpdateProfileRequest(
            name: user.name, // Keep existing name
            email: user.email, // Keep existing email
            role: newRole,
          ));
      await _fetchUsers();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteUser(String uid) async {
    try {
      final repository = ref.read(usersRepositoryProvider);
      await repository.deleteUser(int.parse(uid));
      await _fetchUsers();
    } catch (e) {
      rethrow;
    }
  }
}

final apiUsersProvider =
    StateNotifierProvider<ApiUsersController, AsyncValue<List<UserModel>>>(
        (ref) {
  return ApiUsersController(ref);
});
