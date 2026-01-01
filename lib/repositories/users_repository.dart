import '../services/api/users_api_service.dart';
import '../models/api/auth_models.dart';
import '../core/network/api_response.dart';

class UsersRepository {
  final UsersApiService apiService;

  UsersRepository({required this.apiService});

  Future<PaginatedResponse<AuthUser>> getUsers({
    int? page,
    int? perPage,
    String? search,
    String? role,
    bool? isActive,
  }) async {
    return await apiService.getUsers(
      page: page,
      perPage: perPage,
      search: search,
      role: role,
      isActive: isActive,
    );
  }

  Future<AuthUser> createUser(RegisterRequest request) async {
    final response = await apiService.createUser(request);
    return response.data!;
  }

  Future<AuthUser> getUser(int id) async {
    final response = await apiService.getUser(id);
    return response.data!;
  }

  Future<AuthUser> updateUser(int id, UpdateProfileRequest request) async {
    final response = await apiService.updateUser(id, request);
    return response.data!;
  }

  Future<void> deleteUser(int id) async {
    await apiService.deleteUser(id);
  }

  Future<void> resetPassword(
      int id, String password, String passwordConfirmation) async {
    await apiService.resetPassword(id, password, passwordConfirmation);
  }

  Future<AuthUser> toggleStatus(int id) async {
    final response = await apiService.toggleStatus(id);
    return response.data!;
  }
}
