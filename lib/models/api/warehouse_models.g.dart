// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Warehouse _$WarehouseFromJson(Map<String, dynamic> json) => Warehouse(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      location: json['location'] as String?,
      address: json['address'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      stocksCount: (json['stocks_count'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$WarehouseToJson(Warehouse instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'address': instance.address,
      'is_active': instance.isActive,
      'stocks_count': instance.stocksCount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

WarehouseRequest _$WarehouseRequestFromJson(Map<String, dynamic> json) =>
    WarehouseRequest(
      name: json['name'] as String,
      location: json['location'] as String?,
      address: json['address'] as String?,
      isActive: json['is_active'] as bool?,
    );

Map<String, dynamic> _$WarehouseRequestToJson(WarehouseRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'location': instance.location,
      'address': instance.address,
      'is_active': instance.isActive,
    };

Stock _$StockFromJson(Map<String, dynamic> json) => Stock(
      id: (json['id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      warehouseId: (json['warehouse_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
      lastMovementAt: json['last_movement_at'] as String?,
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
      warehouse: json['warehouse'] == null
          ? null
          : Warehouse.fromJson(json['warehouse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StockToJson(Stock instance) => <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'warehouse_id': instance.warehouseId,
      'quantity': instance.quantity,
      'last_movement_at': instance.lastMovementAt,
      'product': instance.product,
      'warehouse': instance.warehouse,
    };

StockMovement _$StockMovementFromJson(Map<String, dynamic> json) =>
    StockMovement(
      id: (json['id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      warehouseId: (json['warehouse_id'] as num).toInt(),
      fromWarehouseId: (json['from_warehouse_id'] as num?)?.toInt(),
      toWarehouseId: (json['to_warehouse_id'] as num?)?.toInt(),
      type: json['type'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      reference: json['reference'] as String?,
      notes: json['notes'] as String?,
      createdBy: (json['created_by'] as num).toInt(),
      createdAt: json['created_at'] as String,
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
      warehouse: json['warehouse'] == null
          ? null
          : Warehouse.fromJson(json['warehouse'] as Map<String, dynamic>),
      fromWarehouse: json['from_warehouse'] == null
          ? null
          : Warehouse.fromJson(json['from_warehouse'] as Map<String, dynamic>),
      toWarehouse: json['to_warehouse'] == null
          ? null
          : Warehouse.fromJson(json['to_warehouse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StockMovementToJson(StockMovement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'warehouse_id': instance.warehouseId,
      'from_warehouse_id': instance.fromWarehouseId,
      'to_warehouse_id': instance.toWarehouseId,
      'type': instance.type,
      'quantity': instance.quantity,
      'reference': instance.reference,
      'notes': instance.notes,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt,
      'product': instance.product,
      'warehouse': instance.warehouse,
      'from_warehouse': instance.fromWarehouse,
      'to_warehouse': instance.toWarehouse,
    };

StockTransferRequest _$StockTransferRequestFromJson(
        Map<String, dynamic> json) =>
    StockTransferRequest(
      productId: (json['product_id'] as num).toInt(),
      fromWarehouseId: (json['from_warehouse_id'] as num).toInt(),
      toWarehouseId: (json['to_warehouse_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$StockTransferRequestToJson(
        StockTransferRequest instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'from_warehouse_id': instance.fromWarehouseId,
      'to_warehouse_id': instance.toWarehouseId,
      'quantity': instance.quantity,
      'notes': instance.notes,
    };

StockAdjustment _$StockAdjustmentFromJson(Map<String, dynamic> json) =>
    StockAdjustment(
      id: (json['id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      warehouseId: (json['warehouse_id'] as num).toInt(),
      oldQuantity: (json['old_quantity'] as num).toDouble(),
      newQuantity: (json['new_quantity'] as num).toDouble(),
      variance: (json['variance'] as num).toDouble(),
      reason: json['reason'] as String,
      createdBy: (json['created_by'] as num).toInt(),
      createdAt: json['created_at'] as String,
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
      warehouse: json['warehouse'] == null
          ? null
          : Warehouse.fromJson(json['warehouse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StockAdjustmentToJson(StockAdjustment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'warehouse_id': instance.warehouseId,
      'old_quantity': instance.oldQuantity,
      'new_quantity': instance.newQuantity,
      'variance': instance.variance,
      'reason': instance.reason,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt,
      'product': instance.product,
      'warehouse': instance.warehouse,
    };

StockAdjustmentRequest _$StockAdjustmentRequestFromJson(
        Map<String, dynamic> json) =>
    StockAdjustmentRequest(
      productId: (json['product_id'] as num).toInt(),
      warehouseId: (json['warehouse_id'] as num).toInt(),
      newQuantity: (json['new_quantity'] as num).toDouble(),
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$StockAdjustmentRequestToJson(
        StockAdjustmentRequest instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'warehouse_id': instance.warehouseId,
      'new_quantity': instance.newQuantity,
      'reason': instance.reason,
    };
