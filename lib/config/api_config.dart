import 'package:flutter/foundation.dart';

class ApiConfig {
  // Private constructor to prevent instantiation
  ApiConfig._();

  /// Current environment mode
  static const bool _isDevelopment = true; // Set to false for production

  /// Base URLs for different environments
  static const String _androidBaseUrl =
      'http://10.0.2.2:8000/api'; // Android Emulator
  static const String _webBaseUrl =
      'http://localhost:8000/api'; // Web/iOS Simulator
  static const String _productionBaseUrl =
      'https://api.stockflow.app/api'; // Replace with actual production URL

  /// Get current base URL based on environment
  static String get baseUrl {
    if (!_isDevelopment) return _productionBaseUrl;
    if (kIsWeb) return _webBaseUrl;
    return _androidBaseUrl;
  }

  /// API Timeouts (in milliseconds)
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds

  /// Rate Limiting Constants (from API documentation)
  static const Map<String, int> rateLimits = {
    'public': 5, // Login, Register - 5 requests per minute
    'authentication': 60, // Logout, Me, Profile - 60 requests per minute
    'read': 60, // GET operations - 60 requests per minute
    'write': 30, // POST, PUT operations - 30 requests per minute
    'delete': 10, // DELETE operations - 10 requests per minute
    'upload': 10, // Image, QR upload - 10 requests per minute
  };

  /// HTTP Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// Multipart headers for file uploads
  static const Map<String, String> multipartHeaders = {
    'Content-Type': 'multipart/form-data',
    'Accept': 'application/json',
  };

  /// API Endpoints (for reference, actual implementation in retrofit services)
  static const String loginEndpoint = '/login';
  static const String registerEndpoint = '/register';
  static const String logoutEndpoint = '/logout';
  static const String meEndpoint = '/me';
  static const String profileEndpoint = '/profile';

  /// Pagination defaults
  static const int defaultPageSize = 15;
  static const int maxPageSize = 100;

  /// Feature flags
  static const bool useApiBackend = true; // Set to false to use Firebase
  static const bool enableApiLogging = true; // Enable Dio logging in debug mode
  static const bool enableCaching =
      false; // Enable response caching (future feature)

  /// Error messages
  static const String networkErrorMessage =
      'Koneksi internet bermasalah. Silakan coba lagi.';
  static const String serverErrorMessage =
      'Terjadi kesalahan pada server. Silakan coba lagi nanti.';
  static const String unauthorizedMessage =
      'Sesi Anda telah berakhir. Silakan login kembali.';
  static const String forbiddenMessage =
      'Anda tidak memiliki akses untuk melakukan aksi ini.';
  static const String notFoundMessage = 'Data tidak ditemukan.';
  static const String rateLimitMessage =
      'Terlalu banyak permintaan. Silakan tunggu beberapa saat.';
  static const String validationErrorMessage =
      'Data yang Anda masukkan tidak valid.';

  /// Get API URL for web/desktop (localhost instead of 10.0.2.2)
  static String getBaseUrlForPlatform() {
    if (_isDevelopment) {
      // For web/desktop, use localhost
      return 'http://localhost:8000/api';
    }
    return _productionBaseUrl;
  }
}
