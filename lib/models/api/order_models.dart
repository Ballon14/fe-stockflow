import 'package:json_annotation/json_annotation.dart';
import 'product_models.dart';
import 'warehouse_models.dart';
import 'auth_models.dart';

part 'order_models.g.dart';

/// Purchase Order Status
enum PurchaseOrderStatus {
  pending,
  ordered,
  received,
  cancelled,
}

/// Sales Order Status
enum SalesOrderStatus {
  pending,
  ready,
  shipped,
  delivered,
  cancelled,
  returned,
}

/// Purchase Order Model
@JsonSerializable()
class PurchaseOrder {
  final int id;
  @JsonKey(name: 'po_number')
  final String poNumber;
  @JsonKey(name: 'supplier_id')
  final int supplierId;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'order_date')
  final String orderDate;
  @JsonKey(name: 'expected_delivery_date')
  final String? expectedDeliveryDate;
  final String status; // pending, ordered, received, cancelled
  final String? notes;
  @JsonKey(name: 'total_amount')
  final double totalAmount;
  @JsonKey(name: 'created_by')
  final int createdBy;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  // Relations
  final Supplier? supplier;
  final Warehouse? warehouse;
  final AuthUser? creator;
  final List<PurchaseOrderItem>? items;

  PurchaseOrder({
    required this.id,
    required this.poNumber,
    required this.supplierId,
    required this.warehouseId,
    required this.orderDate,
    this.expectedDeliveryDate,
    required this.status,
    this.notes,
    required this.totalAmount,
    required this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.supplier,
    this.warehouse,
    this.creator,
    this.items,
  });

  factory PurchaseOrder.fromJson(Map<String, dynamic> json) =>
      _$PurchaseOrderFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseOrderToJson(this);

  bool get isReceived => status == 'received';
  bool get isCancelled => status == 'cancelled';
  bool get isEditable => status == 'pending';
}

/// Purchase Order Item
@JsonSerializable()
class PurchaseOrderItem {
  final int id;
  @JsonKey(name: 'purchase_order_id')
  final int purchaseOrderId;
  @JsonKey(name: 'product_id')
  final int productId;
  final double quantity;
  @JsonKey(name: 'received_quantity')
  final double receivedQuantity;
  @JsonKey(name: 'unit_price')
  final double unitPrice;
  @JsonKey(name: 'total_price')
  final double totalPrice;

  // Relations
  final Product? product;

  PurchaseOrderItem({
    required this.id,
    required this.purchaseOrderId,
    required this.productId,
    required this.quantity,
    this.receivedQuantity = 0,
    required this.unitPrice,
    required this.totalPrice,
    this.product,
  });

  factory PurchaseOrderItem.fromJson(Map<String, dynamic> json) =>
      _$PurchaseOrderItemFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseOrderItemToJson(this);
}

/// Create/Update Purchase Order Request
@JsonSerializable()
class PurchaseOrderRequest {
  @JsonKey(name: 'supplier_id')
  final int supplierId;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'order_date')
  final String orderDate;
  @JsonKey(name: 'expected_delivery_date')
  final String? expectedDeliveryDate;
  final String? notes;
  final List<PurchaseOrderItemRequest> items;

  PurchaseOrderRequest({
    required this.supplierId,
    required this.warehouseId,
    required this.orderDate,
    this.expectedDeliveryDate,
    this.notes,
    required this.items,
  });

  factory PurchaseOrderRequest.fromJson(Map<String, dynamic> json) =>
      _$PurchaseOrderRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseOrderRequestToJson(this);
}

/// Purchase Order Item Request
@JsonSerializable()
class PurchaseOrderItemRequest {
  @JsonKey(name: 'product_id')
  final int productId;
  final double quantity;
  @JsonKey(name: 'unit_price')
  final double unitPrice;

  PurchaseOrderItemRequest({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  factory PurchaseOrderItemRequest.fromJson(Map<String, dynamic> json) =>
      _$PurchaseOrderItemRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseOrderItemRequestToJson(this);
}

/// Sales Order Model
@JsonSerializable()
class SalesOrder {
  final int id;
  @JsonKey(name: 'so_number')
  final String soNumber;
  @JsonKey(name: 'customer_name')
  final String customerName;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'order_date')
  final String orderDate;
  final String
      status; // pending, ready, shipped, delivered, cancelled, returned
  final String? notes;
  @JsonKey(name: 'total_amount')
  final double totalAmount; // Final amount after tax/discount
  final double subtotal;
  final double tax;
  final double discount;
  @JsonKey(name: 'created_by')
  final int createdBy;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  // Relations
  final Warehouse? warehouse;
  final AuthUser? creator;
  final List<SalesOrderItem>? items;

  SalesOrder({
    required this.id,
    required this.soNumber,
    required this.customerName,
    required this.warehouseId,
    required this.orderDate,
    required this.status,
    this.notes,
    required this.totalAmount,
    this.subtotal = 0,
    this.tax = 0,
    this.discount = 0,
    required this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.warehouse,
    this.creator,
    this.items,
  });

  factory SalesOrder.fromJson(Map<String, dynamic> json) =>
      _$SalesOrderFromJson(json);

  Map<String, dynamic> toJson() => _$SalesOrderToJson(this);

  bool get isShipped => status == 'shipped' || status == 'delivered';
  bool get isCancelled => status == 'cancelled';
  bool get isEditable => status == 'pending';
}

/// Sales Order Item
@JsonSerializable()
class SalesOrderItem {
  final int id;
  @JsonKey(name: 'sales_order_id')
  final int salesOrderId;
  @JsonKey(name: 'product_id')
  final int productId;
  final double quantity;
  @JsonKey(name: 'unit_price')
  final double unitPrice; // Selling price at that time
  @JsonKey(name: 'total_price')
  final double totalPrice;

  // Relations
  final Product? product;

  SalesOrderItem({
    required this.id,
    required this.salesOrderId,
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    this.product,
  });

  factory SalesOrderItem.fromJson(Map<String, dynamic> json) =>
      _$SalesOrderItemFromJson(json);

  Map<String, dynamic> toJson() => _$SalesOrderItemToJson(this);
}

/// Create/Update Sales Order Request
@JsonSerializable()
class SalesOrderRequest {
  @JsonKey(name: 'customer_name')
  final String customerName;
  @JsonKey(name: 'warehouse_id')
  final int warehouseId;
  @JsonKey(name: 'order_date')
  final String orderDate;
  final String? notes;
  final double tax;
  final double discount;
  final List<SalesOrderItemRequest> items;

  SalesOrderRequest({
    required this.customerName,
    required this.warehouseId,
    required this.orderDate,
    this.notes,
    this.tax = 0,
    this.discount = 0,
    required this.items,
  });

  factory SalesOrderRequest.fromJson(Map<String, dynamic> json) =>
      _$SalesOrderRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SalesOrderRequestToJson(this);
}

/// Sales Order Item Request
@JsonSerializable()
class SalesOrderItemRequest {
  @JsonKey(name: 'product_id')
  final int productId;
  final double quantity;
  @JsonKey(name: 'unit_price')
  final double unitPrice;

  SalesOrderItemRequest({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  factory SalesOrderItemRequest.fromJson(Map<String, dynamic> json) =>
      _$SalesOrderItemRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SalesOrderItemRequestToJson(this);
}
