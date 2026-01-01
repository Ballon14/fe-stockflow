import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/auth_models.dart';
import '../../config/api_config.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String baseUrl}) = _AuthApiService;

  /// Register new user
  @POST(ApiConfig.registerEndpoint)
  Future<AuthResponse> register(@Body() RegisterRequest request);

  /// Login user
  @POST(ApiConfig.loginEndpoint)
  Future<AuthResponse> login(@Body() LoginRequest request);

  /// Logout user
  @POST(ApiConfig.logoutEndpoint)
  Future<void> logout();

  /// Get current user profile
  @GET(ApiConfig.meEndpoint)
  Future<AuthUser> getCurrentUser();

  /// Update user profile
  @PUT(ApiConfig.profileEndpoint)
  Future<AuthUser> updateProfile(@Body() UpdateProfileRequest request);
}
