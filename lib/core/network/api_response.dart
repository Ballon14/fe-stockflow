// Generic API Response wrapper
// Represents the standard response format from the StockFlow API

class ApiResponse<T> {
  final bool success;
  final String? message;
  final T? data;
  final Map<String, dynamic>? errors; // Validation errors
  final PaginationMeta? meta; // For paginated responses

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.errors,
    this.meta,
  });

  /// Factory constructor from JSON
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? true,
      message: json['message'] as String?,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T?,
      errors: json['errors'] as Map<String, dynamic>?,
      meta: json['meta'] != null
          ? PaginationMeta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Success response
  factory ApiResponse.success({
    T? data,
    String? message,
    PaginationMeta? meta,
  }) {
    return ApiResponse<T>(
      success: true,
      data: data,
      message: message,
      meta: meta,
    );
  }

  /// Error response
  factory ApiResponse.error({
    required String message,
    Map<String, dynamic>? errors,
  }) {
    return ApiResponse<T>(
      success: false,
      message: message,
      errors: errors,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson(Object? Function(T)? toJsonT) {
    return {
      'success': success,
      if (message != null) 'message': message,
      if (data != null) 'data': toJsonT != null ? toJsonT(data as T) : data,
      if (errors != null) 'errors': errors,
      if (meta != null) 'meta': meta!.toJson(),
    };
  }

  /// Check if response is successful
  bool get isSuccess => success && errors == null;

  /// Check if response has errors
  bool get hasErrors => errors != null && errors!.isNotEmpty;
}

/// Pagination metadata for list responses
class PaginationMeta {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;
  final int? from;
  final int? to;

  PaginationMeta({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
    this.from,
    this.to,
  });

  /// Factory constructor from JSON
  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      currentPage: json['current_page'] ?? json['page'] ?? 1,
      perPage: json['per_page'] ?? json['pageSize'] ?? 15,
      total: json['total'] ?? 0,
      lastPage: json['last_page'] ?? json['totalPages'] ?? 1,
      from: json['from'] as int?,
      to: json['to'] as int?,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'per_page': perPage,
      'total': total,
      'last_page': lastPage,
      if (from != null) 'from': from,
      if (to != null) 'to': to,
    };
  }

  /// Check if there are more pages
  bool get hasNextPage => currentPage < lastPage;

  /// Check if there is a previous page
  bool get hasPreviousPage => currentPage > 1;

  /// Get next page number
  int? get nextPage => hasNextPage ? currentPage + 1 : null;

  /// Get previous page number
  int? get previousPage => hasPreviousPage ? currentPage - 1 : null;

  /// Total items shown (from-to range)
  int get itemsShown {
    if (from != null && to != null) {
      return to! - from! + 1;
    }
    return 0;
  }

  @override
  String toString() {
    return 'Page $currentPage of $lastPage (showing ${from ?? 0}-${to ?? 0} of $total)';
  }
}

/// Paginated list response
class PaginatedResponse<T> {
  final List<T> data;
  final PaginationMeta meta;

  PaginatedResponse({
    required this.data,
    required this.meta,
  });

  /// Factory constructor from JSON
  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    var dataJson = json['data'];
    var metaJson = json['meta'] ?? json;

    // Handle case where 'data' contains the pagination object (Laravel Resource collection)
    if (dataJson is Map<String, dynamic>) {
      metaJson = dataJson; // Metadata is inside the data object
      dataJson = dataJson['data']; // Actual list is nested inside
    }

    final dataList = dataJson as List? ?? [];

    return PaginatedResponse<T>(
      data: dataList
          .map((item) => fromJsonT(item as Map<String, dynamic>))
          .toList(),
      meta: PaginationMeta.fromJson(metaJson),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) toJsonT) {
    return {
      'data': data.map((item) => toJsonT(item)).toList(),
      'meta': meta.toJson(),
    };
  }

  /// Check if there are items
  bool get isEmpty => data.isEmpty;

  /// Check if has items
  bool get isNotEmpty => data.isNotEmpty;

  /// Get total items count
  int get totalItems => meta.total;

  @override
  String toString() {
    return 'PaginatedResponse: ${data.length} items, ${meta.toString()}';
  }
}
