import 'package:json_annotation/json_annotation.dart';
import 'product_models.dart';

part 'warehouse_models.g.dart';

/// Warehouse model
@JsonSerializable()
class Warehouse {
  final int id;
  final String name;
  final String? location;
  final String? address;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'stocks_count')
  final int? stocksCount;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Warehouse({
    required this.id,
    required this.name,
    this.location,
    this.address,
    this.isActive = true,
    this.stocksCount,
    this.createdAt,
    this.updatedAt,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) =>
      _$WarehouseFromJson(json);

  Map<String, dynamic> toJson() => _$WarehouseToJson(this);
}

/// Warehouse Request
@JsonSerializable()
class WarehouseRequest {
  final String name;
  final String? location;
  final String? address;
  @JsonKey(name: 'is_active')
  final bool? isActive;

  WarehouseRequest({
    required this.name,
    this.location,
    this.address,
    this.isActive,
  });

  factory WarehouseRequest.fromJson(Map<String, dynamic> json) =>
      _$WarehouseRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WarehouseRequestToJson(this);
}

/// Stock (product stock in warehouse)
@JsonSerializable()
class Stock {
  final int id;
  @JsonKey(name: 'product_id')
  final int productId;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  final double quantity;
  @JsonKey(name: 'last_movement_at')
  final String? lastMovementAt;

  // Relations
  final Product? product;
  final Warehouse? warehouse;

  Stock({
    required this.id,
    required this.productId,
    required this.warehouseId,
    required this.quantity,
    this.lastMovementAt,
    this.product,
    this.warehouse,
  });

  factory Stock.fromJson(Map<String, dynamic> json) => _$StockFromJson(json);

  Map<String, dynamic> toJson() => _$StockToJson(this);
}

/// Stock Movement model
@JsonSerializable()
class StockMovement {
  final int id;
  @JsonKey(name: 'product_id')
  final int productId;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'from_warehouse_id')
  final int? fromWarehouseId;
  @JsonKey(name: 'to_warehouse_id')
  final int? toWarehouseId;
  final String type; // 'IN', 'OUT', 'TRANSFER', 'ADJUSTMENT'
  final double quantity;
  final String? reference; // PO number, SO number, etc.
  final String? notes;
  @JsonKey(name: 'created_by')
  final int createdBy;
  @JsonKey(name: 'created_at')
  final String createdAt;

  // Relations
  final Product? product;
  final Warehouse? warehouse;
  @JsonKey(name: 'from_warehouse')
  final Warehouse? fromWarehouse;
  @JsonKey(name: 'to_warehouse')
  final Warehouse? toWarehouse;

  StockMovement({
    required this.id,
    required this.productId,
    required this.warehouseId,
    this.fromWarehouseId,
    this.toWarehouseId,
    required this.type,
    required this.quantity,
    this.reference,
    this.notes,
    required this.createdBy,
    required this.createdAt,
    this.product,
    this.warehouse,
    this.fromWarehouse,
    this.toWarehouse,
  });

  factory StockMovement.fromJson(Map<String, dynamic> json) =>
      _$StockMovementFromJson(json);

  Map<String, dynamic> toJson() => _$StockMovementToJson(this);

  /// Get movement direction icon
  String get directionIcon {
    switch (type) {
      case 'IN':
        return '⬇️';
      case 'OUT':
        return '⬆️';
      case 'TRANSFER':
        return '↔️';
      case 'ADJUSTMENT':
        return '🔧';
      default:
        return '•';
    }
  }

  /// Get movement type display name
  String get typeDisplayName {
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

/// Stock Movement Transfer Request
@JsonSerializable()
class StockTransferRequest {
  @JsonKey(name: 'product_id')
  final int productId;
  @JsonKey(name: 'from_warehouse_id')
  final int fromWarehouseId;
  @JsonKey(name: 'to_warehouse_id')
  final int toWarehouseId;
  final double quantity;
  final String? notes;

  StockTransferRequest({
    required this.productId,
    required this.fromWarehouseId,
    required this.toWarehouseId,
    required this.quantity,
    this.notes,
  });

  factory StockTransferRequest.fromJson(Map<String, dynamic> json) =>
      _$StockTransferRequestFromJson(json);

  Map<String, dynamic> toJson() => _$StockTransferRequestToJson(this);
}

/// Stock Adjustment model
@JsonSerializable()
class StockAdjustment {
  final int id;
  @JsonKey(name: 'product_id')
  final int productId;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'old_quantity')
  final double oldQuantity;
  @JsonKey(name: 'new_quantity')
  final double newQuantity;
  final double variance;
  final String reason;
  @JsonKey(name: 'created_by')
  final int createdBy;
  @JsonKey(name: 'created_at')
  final String createdAt;

  // Relations
  final Product? product;
  final Warehouse? warehouse;

  StockAdjustment({
    required this.id,
    required this.productId,
    required this.warehouseId,
    required this.oldQuantity,
    required this.newQuantity,
    required this.variance,
    required this.reason,
    required this.createdBy,
    required this.createdAt,
    this.product,
    this.warehouse,
  });

  factory StockAdjustment.fromJson(Map<String, dynamic> json) =>
      _$StockAdjustmentFromJson(json);

  Map<String, dynamic> toJson() => _$StockAdjustmentToJson(this);

  /// Check if adjustment increased stock
  bool get isIncrease => variance > 0;

  /// Check if adjustment decreased stock
  bool get isDecrease => variance < 0;
}

/// Stock Adjustment Request
@JsonSerializable()
class StockAdjustmentRequest {
  @JsonKey(name: 'product_id')
  final int productId;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'new_quantity')
  final double newQuantity;
  final String reason;

  StockAdjustmentRequest({
    required this.productId,
    required this.warehouseId,
    required this.newQuantity,
    required this.reason,
  });

  factory StockAdjustmentRequest.fromJson(Map<String, dynamic> json) =>
      _$StockAdjustmentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$StockAdjustmentRequestToJson(this);
}
