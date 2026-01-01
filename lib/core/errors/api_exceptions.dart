// Custom API Exceptions
// These exceptions are thrown by the ErrorInterceptor and represent
// different HTTP error scenarios

/// Base API Exception
abstract class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => message;
}

/// 401 Unauthorized - Invalid or expired token
class UnauthorizedException extends ApiException {
  UnauthorizedException({
    super.message = 'Sesi Anda telah berakhir. Silakan login kembali.',
  }) : super(statusCode: 401);
}

/// 403 Forbidden - Insufficient permissions
class ForbiddenException extends ApiException {
  ForbiddenException({
    super.message = 'Anda tidak memiliki akses untuk melakukan aksi ini.',
  }) : super(statusCode: 403);
}

/// 404 Not Found - Resource not found
class NotFoundException extends ApiException {
  NotFoundException({
    super.message = 'Data tidak ditemukan.',
  }) : super(statusCode: 404);
}

/// 422 Validation Error - Request data validation failed
class ValidationException extends ApiException {
  final Map<String, dynamic>? errors;

  ValidationException({
    super.message = 'Data yang Anda masukkan tidak valid.',
    this.errors,
  }) : super(statusCode: 422);

  /// Get first error message from validation errors
  String? getFirstError() {
    if (errors == null || errors!.isEmpty) return null;

    final firstKey = errors!.keys.first;
    final firstError = errors![firstKey];

    if (firstError is List && firstError.isNotEmpty) {
      return firstError.first.toString();
    } else if (firstError is String) {
      return firstError;
    }

    return null;
  }

  /// Get error message for specific field
  String? getFieldError(String field) {
    if (errors == null || !errors!.containsKey(field)) return null;

    final error = errors![field];
    if (error is List && error.isNotEmpty) {
      return error.first.toString();
    } else if (error is String) {
      return error;
    }

    return null;
  }

  /// Get all error messages as a formatted string
  String getAllErrors() {
    if (errors == null || errors!.isEmpty) return message;

    final buffer = StringBuffer();
    errors!.forEach((field, error) {
      if (error is List && error.isNotEmpty) {
        buffer.writeln('• ${error.first}');
      } else if (error is String) {
        buffer.writeln('• $error');
      }
    });

    return buffer.toString().trim();
  }
}

/// 429 Rate Limit Exceeded
class RateLimitException extends ApiException {
  final int retryAfter; // seconds

  RateLimitException({
    super.message = 'Terlalu banyak permintaan. Silakan tunggu beberapa saat.',
    required this.retryAfter,
  }) : super(statusCode: 429);

  /// Get formatted retry message
  String getRetryMessage() {
    if (retryAfter < 60) {
      return '$message Coba lagi dalam $retryAfter detik.';
    } else {
      final minutes = (retryAfter / 60).ceil();
      return '$message Coba lagi dalam $minutes menit.';
    }
  }
}

/// 500+ Server Error
class ServerException extends ApiException {
  ServerException({
    super.message = 'Terjadi kesalahan pada server. Silakan coba lagi nanti.',
  }) : super(statusCode: 500);
}

/// Network Error - No internet connection, timeout, etc.
class NetworkException extends ApiException {
  NetworkException({
    super.message = 'Koneksi internet bermasalah. Silakan coba lagi.',
  });
}

/// Unknown Error - Catch-all for unexpected errors
class UnknownApiException extends ApiException {
  final dynamic originalError;

  UnknownApiException({
    super.message = 'Terjadi kesalahan yang tidak diketahui.',
    this.originalError,
  });

  @override
  String toString() {
    if (originalError != null) {
      return '$message\nDetail: $originalError';
    }
    return message;
  }
}
