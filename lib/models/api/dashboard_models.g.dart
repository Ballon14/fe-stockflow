// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardStats _$DashboardStatsFromJson(Map<String, dynamic> json) =>
    DashboardStats(
      totalProducts: (json['total_products'] as num?)?.toInt() ?? 0,
      totalCategories: (json['total_categories'] as num?)?.toInt() ?? 0,
      totalSuppliers: (json['total_suppliers'] as num?)?.toInt() ?? 0,
      totalWarehouses: (json['total_warehouses'] as num?)?.toInt() ?? 0,
      lowStockCount: (json['low_stock_count'] as num?)?.toInt() ?? 0,
      outOfStockCount: (json['out_of_stock_count'] as num?)?.toInt() ?? 0,
      totalStockValue: (json['total_stock_value'] as num?)?.toDouble() ?? 0.0,
      recentMovementsCount:
          (json['recent_movements_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DashboardStatsToJson(DashboardStats instance) =>
    <String, dynamic>{
      'total_products': instance.totalProducts,
      'total_categories': instance.totalCategories,
      'total_suppliers': instance.totalSuppliers,
      'total_warehouses': instance.totalWarehouses,
      'low_stock_count': instance.lowStockCount,
      'out_of_stock_count': instance.outOfStockCount,
      'total_stock_value': instance.totalStockValue,
      'recent_movements_count': instance.recentMovementsCount,
    };

RecentMovement _$RecentMovementFromJson(Map<String, dynamic> json) =>
    RecentMovement(
      id: (json['id'] as num).toInt(),
      productName: json['product_name'] as String,
      productSku: json['product_sku'] as String,
      warehouseName: json['warehouse_name'] as String,
      type: json['type'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$RecentMovementToJson(RecentMovement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_name': instance.productName,
      'product_sku': instance.productSku,
      'warehouse_name': instance.warehouseName,
      'type': instance.type,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'created_at': instance.createdAt,
    };
