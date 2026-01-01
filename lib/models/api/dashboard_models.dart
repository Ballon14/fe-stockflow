import 'package:json_annotation/json_annotation.dart';

part 'dashboard_models.g.dart';

/// Dashboard Statistics
@JsonSerializable()
class DashboardStats {
  @JsonKey(name: 'total_products', defaultValue: 0)
  final int totalProducts;
  @JsonKey(name: 'total_categories', defaultValue: 0)
  final int totalCategories;
  @JsonKey(name: 'total_suppliers', defaultValue: 0)
  final int totalSuppliers;
  @JsonKey(name: 'total_warehouses', defaultValue: 0)
  final int totalWarehouses;
  @JsonKey(name: 'low_stock_count', defaultValue: 0)
  final int lowStockCount;
  @JsonKey(name: 'out_of_stock_count', defaultValue: 0)
  final int outOfStockCount;
  @JsonKey(name: 'total_stock_value', defaultValue: 0.0)
  final double totalStockValue;
  @JsonKey(name: 'recent_movements_count', defaultValue: 0)
  final int recentMovementsCount;

  DashboardStats({
    required this.totalProducts,
    required this.totalCategories,
    required this.totalSuppliers,
    required this.totalWarehouses,
    required this.lowStockCount,
    required this.outOfStockCount,
    required this.totalStockValue,
    required this.recentMovementsCount,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardStatsToJson(this);
}

/// Recent Movement (simplified for dashboard)
@JsonSerializable()
class RecentMovement {
  final int id;
  @JsonKey(name: 'product_name')
  final String productName;
  @JsonKey(name: 'product_sku')
  final String productSku;
  @JsonKey(name: 'warehouse_name')
  final String warehouseName;
  final String type;
  final double quantity;
  final String unit;
  @JsonKey(name: 'created_at')
  final String createdAt;

  RecentMovement({
    required this.id,
    required this.productName,
    required this.productSku,
    required this.warehouseName,
    required this.type,
    required this.quantity,
    required this.unit,
    required this.createdAt,
  });

  factory RecentMovement.fromJson(Map<String, dynamic> json) =>
      _$RecentMovementFromJson(json);

  Map<String, dynamic> toJson() => _$RecentMovementToJson(this);

  /// Get movement color
  String get displayType {
    switch (type) {
      case 'IN':
        return 'Stock In';
      case 'OUT':
        return 'Stock Out';
      case 'TRANSFER':
        return 'Transfer';
      case 'ADJUSTMENT':
        return 'Adjustment';
      default:
        return type;
    }
  }
}
