import 'package:dio/dio.dart';
import '../../config/api_config.dart';
import '../../services/token_service.dart';
import '../../utils/app_logger.dart';
import '../errors/api_exceptions.dart';

/// Interceptor to handle authentication
class AuthInterceptor extends Interceptor {
  final TokenService _tokenService = TokenService();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    // Skip auth for public endpoints
    if (_isPublicEndpoint(options.path)) {
      return handler.next(options);
    }

    // Add valid token if available
    final token = await _tokenService.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }

  bool _isPublicEndpoint(String path) {
    return path.contains(ApiConfig.loginEndpoint) ||
        path.contains(ApiConfig.registerEndpoint);
  }
}

/// Interceptor to log requests/responses (Custom wrapper or additional logic)
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (ApiConfig.enableApiLogging) {
      // standard logging handled by PrettyDioLogger, this is for custom logic if needed
    }
    super.onRequest(options, handler);
  }
}

/// Interceptor to transform errors
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Basic handling: check 401
    if (err.response?.statusCode == 401) {
      AppLogger.error('Unauthorized access', 'API', err);
    }
    super.onError(err, handler);
  }

  // Helper method accessible if needed explicitly, but typically interceptors
  // just pass the error through. Repositories usually catch DioException and
  // map to custom exceptions.
  // Alternatively, we can throw a new DioException with the custom exception
  // embedded, but that's complex.
  // For now, let's leave transformation to Repository layer which calls this:
  static Exception handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(message: 'Koneksi timeout. Silakan coba lagi.');
      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);
      case DioExceptionType.cancel:
        return NetworkException(message: 'Request dibatalkan.');
      case DioExceptionType.unknown:
        return NetworkException(message: ApiConfig.networkErrorMessage);
      default:
        return NetworkException(message: ApiConfig.networkErrorMessage);
    }
  }

  static Exception _handleBadResponse(Response? response) {
    if (response == null) {
      return ServerException(message: ApiConfig.serverErrorMessage);
    }

    final statusCode = response.statusCode ?? 500;
    final message = _extractErrorMessage(response.data);

    switch (statusCode) {
      case 400:
        return ValidationException(message: message);
      case 401:
        return UnauthorizedException(message: message);
      case 403:
        return ForbiddenException(message: message);
      case 404:
        return NotFoundException(message: message);
      case 422:
        return ValidationException(
            message: message, errors: _extractErrors(response.data));
      case 429:
        // Extract Retry-After header if possible, default to 60s
        int retryAfter = 60;
        final retryHeader = response.headers.value('retry-after');
        if (retryHeader != null) {
          retryAfter = int.tryParse(retryHeader) ?? 60;
        }
        return RateLimitException(message: message, retryAfter: retryAfter);
      case 500:
      default:
        return ServerException(message: message);
    }
  }

  static String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) return data['message'];
      if (data.containsKey('error')) return data['error'];
    }
    return ApiConfig.serverErrorMessage;
  }

  static Map<String, dynamic>? _extractErrors(dynamic data) {
    if (data is Map<String, dynamic> && data.containsKey('errors')) {
      return data['errors'];
    }
    return null;
  }
}
