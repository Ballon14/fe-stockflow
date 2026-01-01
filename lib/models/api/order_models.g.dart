// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseOrder _$PurchaseOrderFromJson(Map<String, dynamic> json) =>
    PurchaseOrder(
      id: (json['id'] as num).toInt(),
      poNumber: json['po_number'] as String,
      supplierId: (json['supplier_id'] as num).toInt(),
      warehouseId: (json['warehouse_id'] as num).toInt(),
      orderDate: json['order_date'] as String,
      expectedDeliveryDate: json['expected_delivery_date'] as String?,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      totalAmount: (json['total_amount'] as num).toDouble(),
      createdBy: (json['created_by'] as num).toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      supplier: json['supplier'] == null
          ? null
          : Supplier.fromJson(json['supplier'] as Map<String, dynamic>),
      warehouse: json['warehouse'] == null
          ? null
          : Warehouse.fromJson(json['warehouse'] as Map<String, dynamic>),
      creator: json['creator'] == null
          ? null
          : AuthUser.fromJson(json['creator'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => PurchaseOrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PurchaseOrderToJson(PurchaseOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'po_number': instance.poNumber,
      'supplier_id': instance.supplierId,
      'warehouse_id': instance.warehouseId,
      'order_date': instance.orderDate,
      'expected_delivery_date': instance.expectedDeliveryDate,
      'status': instance.status,
      'notes': instance.notes,
      'total_amount': instance.totalAmount,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'supplier': instance.supplier,
      'warehouse': instance.warehouse,
      'creator': instance.creator,
      'items': instance.items,
    };

PurchaseOrderItem _$PurchaseOrderItemFromJson(Map<String, dynamic> json) =>
    PurchaseOrderItem(
      id: (json['id'] as num).toInt(),
      purchaseOrderId: (json['purchase_order_id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
      receivedQuantity: (json['received_quantity'] as num?)?.toDouble() ?? 0,
      unitPrice: (json['unit_price'] as num).toDouble(),
      totalPrice: (json['total_price'] as num).toDouble(),
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PurchaseOrderItemToJson(PurchaseOrderItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'purchase_order_id': instance.purchaseOrderId,
      'product_id': instance.productId,
      'quantity': instance.quantity,
      'received_quantity': instance.receivedQuantity,
      'unit_price': instance.unitPrice,
      'total_price': instance.totalPrice,
      'product': instance.product,
    };

PurchaseOrderRequest _$PurchaseOrderRequestFromJson(
        Map<String, dynamic> json) =>
    PurchaseOrderRequest(
      supplierId: (json['supplier_id'] as num).toInt(),
      warehouseId: (json['warehouse_id'] as num).toInt(),
      orderDate: json['order_date'] as String,
      expectedDeliveryDate: json['expected_delivery_date'] as String?,
      notes: json['notes'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((e) =>
              PurchaseOrderItemRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PurchaseOrderRequestToJson(
        PurchaseOrderRequest instance) =>
    <String, dynamic>{
      'supplier_id': instance.supplierId,
      'warehouse_id': instance.warehouseId,
      'order_date': instance.orderDate,
      'expected_delivery_date': instance.expectedDeliveryDate,
      'notes': instance.notes,
      'items': instance.items,
    };

PurchaseOrderItemRequest _$PurchaseOrderItemRequestFromJson(
        Map<String, dynamic> json) =>
    PurchaseOrderItemRequest(
      productId: (json['product_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
      unitPrice: (json['unit_price'] as num).toDouble(),
    );

Map<String, dynamic> _$PurchaseOrderItemRequestToJson(
        PurchaseOrderItemRequest instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'quantity': instance.quantity,
      'unit_price': instance.unitPrice,
    };

SalesOrder _$SalesOrderFromJson(Map<String, dynamic> json) => SalesOrder(
      id: (json['id'] as num).toInt(),
      soNumber: json['so_number'] as String,
      customerName: json['customer_name'] as String,
      warehouseId: (json['warehouse_id'] as num).toInt(),
      orderDate: json['order_date'] as String,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      totalAmount: (json['total_amount'] as num).toDouble(),
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0,
      tax: (json['tax'] as num?)?.toDouble() ?? 0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0,
      createdBy: (json['created_by'] as num).toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      warehouse: json['warehouse'] == null
          ? null
          : Warehouse.fromJson(json['warehouse'] as Map<String, dynamic>),
      creator: json['creator'] == null
          ? null
          : AuthUser.fromJson(json['creator'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => SalesOrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SalesOrderToJson(SalesOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'so_number': instance.soNumber,
      'customer_name': instance.customerName,
      'warehouse_id': instance.warehouseId,
      'order_date': instance.orderDate,
      'status': instance.status,
      'notes': instance.notes,
      'total_amount': instance.totalAmount,
      'subtotal': instance.subtotal,
      'tax': instance.tax,
      'discount': instance.discount,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'warehouse': instance.warehouse,
      'creator': instance.creator,
      'items': instance.items,
    };

SalesOrderItem _$SalesOrderItemFromJson(Map<String, dynamic> json) =>
    SalesOrderItem(
      id: (json['id'] as num).toInt(),
      salesOrderId: (json['sales_order_id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
      unitPrice: (json['unit_price'] as num).toDouble(),
      totalPrice: (json['total_price'] as num).toDouble(),
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SalesOrderItemToJson(SalesOrderItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sales_order_id': instance.salesOrderId,
      'product_id': instance.productId,
      'quantity': instance.quantity,
      'unit_price': instance.unitPrice,
      'total_price': instance.totalPrice,
      'product': instance.product,
    };

SalesOrderRequest _$SalesOrderRequestFromJson(Map<String, dynamic> json) =>
    SalesOrderRequest(
      customerName: json['customer_name'] as String,
      warehouseId: (json['warehouse_id'] as num).toInt(),
      orderDate: json['order_date'] as String,
      notes: json['notes'] as String?,
      tax: (json['tax'] as num?)?.toDouble() ?? 0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0,
      items: (json['items'] as List<dynamic>)
          .map((e) => SalesOrderItemRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SalesOrderRequestToJson(SalesOrderRequest instance) =>
    <String, dynamic>{
      'customer_name': instance.customerName,
      'warehouse_id': instance.warehouseId,
      'order_date': instance.orderDate,
      'notes': instance.notes,
      'tax': instance.tax,
      'discount': instance.discount,
      'items': instance.items,
    };

SalesOrderItemRequest _$SalesOrderItemRequestFromJson(
        Map<String, dynamic> json) =>
    SalesOrderItemRequest(
      productId: (json['product_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
      unitPrice: (json['unit_price'] as num).toDouble(),
    );

Map<String, dynamic> _$SalesOrderItemRequestToJson(
        SalesOrderItemRequest instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'quantity': instance.quantity,
      'unit_price': instance.unitPrice,
    };
