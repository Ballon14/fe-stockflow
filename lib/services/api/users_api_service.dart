import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/auth_models.dart';
import '../../core/network/api_response.dart';

part 'users_api_service.g.dart';

@RestApi()
abstract class UsersApiService {
  factory UsersApiService(Dio dio, {String baseUrl}) = _UsersApiService;

  /// Get all users
  @GET('/users')
  Future<PaginatedResponse<AuthUser>> getUsers({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
    @Query('role') String? role,
    @Query('is_active') bool? isActive,
  });

  /// Create user
  @POST('/users')
  Future<ApiResponse<AuthUser>> createUser(@Body() RegisterRequest request);

  /// Get user details
  @GET('/users/{id}')
  Future<ApiResponse<AuthUser>> getUser(@Path('id') int id);

  /// Update user
  @PUT('/users/{id}')
  Future<ApiResponse<AuthUser>> updateUser(
    @Path('id') int id,
    @Body() UpdateProfileRequest request,
  );

  /// Delete user
  @DELETE('/users/{id}')
  Future<void> deleteUser(@Path('id') int id);

  /// Reset user password
  @POST('/users/{id}/reset-password')
  Future<void> resetPassword(
    @Path('id') int id,
    @Field('password') String password,
    @Field('password_confirmation') String passwordConfirmation,
  );

  /// Toggle user status
  @POST('/users/{id}/toggle-status')
  Future<ApiResponse<AuthUser>> toggleStatus(@Path('id') int id);

  /// Get user activity
  @GET('/users/{id}/activity')
  Future<ApiResponse<List<dynamic>>> getUserActivity(@Path('id') int id);
}
