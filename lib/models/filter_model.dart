import 'package:flutter/material.dart';
import 'item_model.dart';

/// Filter model for items
class ItemFilter {
  final String? searchQuery;
  final DateTimeRange? dateRange;
  final StockLevelFilter? stockLevel;
  final List<String>? suppliers;
  final List<String>? warehouses;
  final List<String>? categories;
  final double? minStock;
  final double? maxStock;
  final String? sortBy;
  final bool sortAscending;

  const ItemFilter({
    this.searchQuery,
    this.dateRange,
    this.stockLevel,
    this.categories,
    this.suppliers,
    this.warehouses,
    this.minStock,
    this.maxStock,
    this.sortBy,
    this.sortAscending = true,
  });

  ItemFilter copyWith({
    String? searchQuery,
    DateTimeRange? dateRange,
    StockLevelFilter? stockLevel,
    List<String>? categories,
    List<String>? suppliers,
    List<String>? warehouses,
    double? minStock,
    double? maxStock,
    String? sortBy,
    bool? sortAscending,
  }) {
    return ItemFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      dateRange: dateRange ?? this.dateRange,
      stockLevel: stockLevel ?? this.stockLevel,
      categories: categories ?? this.categories,
      suppliers: suppliers ?? this.suppliers,
      warehouses: warehouses ?? this.warehouses,
      minStock: minStock ?? this.minStock,
      maxStock: maxStock ?? this.maxStock,
      sortBy: sortBy ?? this.sortBy,
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }

  /// Apply filter to list of items (Client-side)
  List<ItemModel> apply(List<ItemModel> items) {
    return items.where((item) {
      // 1. Search Query
      if (searchQuery != null && searchQuery!.isNotEmpty) {
        final query = searchQuery!.toLowerCase();
        if (!item.name.toLowerCase().contains(query) &&
            !item.sku.toLowerCase().contains(query)) {
          return false;
        }
      }

      // 2. Date Range
      if (dateRange != null) {
        if (item.createdAt.isBefore(dateRange!.start) ||
            item.createdAt.isAfter(dateRange!.end)) {
          return false;
        }
      }

      // 3. Stock Level
      if (stockLevel != null && stockLevel != StockLevelFilter.all) {
        // Requires currentStock in ItemModel
        switch (stockLevel!) {
          case StockLevelFilter.inStock:
            if (item.currentStock <= 0) return false;
            break;
          case StockLevelFilter.lowStock:
            if (item.currentStock > item.reorderLevel) return false;
            break;
          case StockLevelFilter.outOfStock:
            if (item.currentStock > 0) return false;
            break;
          default:
            break;
        }
      }

      // 4. Stock Range
      if (minStock != null && item.currentStock < minStock!) return false;
      if (maxStock != null && item.currentStock > maxStock!) return false;

      // Note: Category/Supplier filtering not supported in legacy client-side model strictly unless we add fields to ItemModel
      // For now, ignoring Category/Supplier in client-side legacy filter implementation

      return true;
    }).toList();
  }

  /// Check if any filter is active
  bool get hasActiveFilters =>
      searchQuery != null && searchQuery!.isNotEmpty ||
      dateRange != null ||
      stockLevel != null ||
      categories != null && categories!.isNotEmpty ||
      minStock != null ||
      maxStock != null;

  /// Clear all filters
  ItemFilter clear() {
    return const ItemFilter();
  }

  /// Convert to map for storage
  Map<String, dynamic> toMap() {
    return {
      'searchQuery': searchQuery,
      'dateRangeStart': dateRange?.start.toIso8601String(),
      'dateRangeEnd': dateRange?.end.toIso8601String(),
      'stockLevel': stockLevel?.name,
      'categories': categories,
      'suppliers': suppliers,
      'warehouses': warehouses,
      'minStock': minStock,
      'maxStock': maxStock,
      'sortBy': sortBy,
      'sortAscending': sortAscending,
    };
  }

  /// Create from map
  factory ItemFilter.fromMap(Map<String, dynamic> map) {
    return ItemFilter(
      searchQuery: map['searchQuery'],
      dateRange: map['dateRangeStart'] != null && map['dateRangeEnd'] != null
          ? DateTimeRange(
              start: DateTime.parse(map['dateRangeStart']),
              end: DateTime.parse(map['dateRangeEnd']),
            )
          : null,
      stockLevel: map['stockLevel'] != null
          ? StockLevelFilter.values
              .firstWhere((e) => e.name == map['stockLevel'])
          : null,
      categories: map['categories'] != null
          ? List<String>.from(map['categories'])
          : null,
      suppliers:
          map['suppliers'] != null ? List<String>.from(map['suppliers']) : null,
      warehouses: map['warehouses'] != null
          ? List<String>.from(map['warehouses'])
          : null,
      minStock: map['minStock']?.toDouble(),
      maxStock: map['maxStock']?.toDouble(),
      sortBy: map['sortBy'],
      sortAscending: map['sortAscending'] ?? true,
    );
  }
}

/// Stock level filter options
enum StockLevelFilter {
  all,
  inStock,
  lowStock,
  outOfStock,
}

extension StockLevelFilterExtension on StockLevelFilter {
  String get displayName {
    switch (this) {
      case StockLevelFilter.all:
        return 'All Items';
      case StockLevelFilter.inStock:
        return 'In Stock';
      case StockLevelFilter.lowStock:
        return 'Low Stock';
      case StockLevelFilter.outOfStock:
        return 'Out of Stock';
    }
  }

  IconData get icon {
    switch (this) {
      case StockLevelFilter.all:
        return Icons.inventory_2;
      case StockLevelFilter.inStock:
        return Icons.check_circle;
      case StockLevelFilter.lowStock:
        return Icons.warning_amber;
      case StockLevelFilter.outOfStock:
        return Icons.cancel;
    }
  }

  Color get color {
    switch (this) {
      case StockLevelFilter.all:
        return Colors.blue;
      case StockLevelFilter.inStock:
        return Colors.green;
      case StockLevelFilter.lowStock:
        return Colors.orange;
      case StockLevelFilter.outOfStock:
        return Colors.red;
    }
  }
}
