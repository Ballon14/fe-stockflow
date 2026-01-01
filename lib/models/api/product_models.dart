import 'package:json_annotation/json_annotation.dart';

part 'product_models.g.dart';

/// Product model (API compatible)
@JsonSerializable()
class Product {
  final int id;
  @JsonKey(name: 'category_id')
  final int categoryId;
  @JsonKey(name: 'supplier_id')
  final int? supplierId;
  final String sku;
  final String name;
  final String? description;
  final String unit;
  @JsonKey(name: 'min_stock')
  final double minStock;
  @JsonKey(name: 'purchase_price')
  final double purchasePrice;
  @JsonKey(name: 'selling_price')
  final double sellingPrice;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'is_active')
  final bool isActive;

  // Stock information (from API response)
  @JsonKey(name: 'current_stock')
  final double? currentStock;
  @JsonKey(name: 'stock_value')
  final double? stockValue;

  // Relations (optional, included with query parameters)
  final Category? category;
  final Supplier? supplier;

  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Product({
    required this.id,
    required this.categoryId,
    this.supplierId,
    required this.sku,
    required this.name,
    this.description,
    required this.unit,
    required this.minStock,
    required this.purchasePrice,
    required this.sellingPrice,
    this.imageUrl,
    this.isActive = true,
    this.currentStock,
    this.stockValue,
    this.category,
    this.supplier,
    this.createdAt,
    this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);

  /// Check if product is low stock
  bool get isLowStock => (currentStock ?? 0) <= minStock;

  /// Get stock status
  String get stockStatus {
    if (currentStock == null) return 'Unknown';
    if (currentStock! <= 0) return 'Out of Stock';
    if (isLowStock) return 'Low Stock';
    return 'In Stock';
  }

  /// Get profit margin
  double get profitMargin {
    if (purchasePrice <= 0) return 0;
    return ((sellingPrice - purchasePrice) / purchasePrice) * 100;
  }
}

/// Create/Update Product Request
@JsonSerializable()
class ProductRequest {
  @JsonKey(name: 'category_id')
  final int categoryId;
  @JsonKey(name: 'supplier_id')
  final int? supplierId;
  final String sku;
  final String name;
  final String? description;
  final String unit;
  @JsonKey(name: 'min_stock')
  final double minStock;
  @JsonKey(name: 'purchase_price')
  final double purchasePrice;
  @JsonKey(name: 'selling_price')
  final double sellingPrice;
  @JsonKey(name: 'is_active')
  final bool? isActive;

  ProductRequest({
    required this.categoryId,
    this.supplierId,
    required this.sku,
    required this.name,
    this.description,
    required this.unit,
    required this.minStock,
    required this.purchasePrice,
    required this.sellingPrice,
    this.isActive,
  });

  factory ProductRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProductRequestToJson(this);
}

/// Category model
@JsonSerializable()
class Category {
  final int id;
  final String name;
  final String? description;
  @JsonKey(name: 'products_count')
  final int? productsCount;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Category({
    required this.id,
    required this.name,
    this.description,
    this.productsCount,
    this.createdAt,
    this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

/// Category Request
@JsonSerializable()
class CategoryRequest {
  final String name;
  final String? description;

  CategoryRequest({
    required this.name,
    this.description,
  });

  factory CategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$CategoryRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryRequestToJson(this);
}

/// Supplier model
@JsonSerializable()
class Supplier {
  final int id;
  final String name;
  final String? phone;
  final String? email;
  final String? address;
  @JsonKey(name: 'products_count')
  final int? productsCount;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Supplier({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.address,
    this.productsCount,
    this.createdAt,
    this.updatedAt,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) =>
      _$SupplierFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierToJson(this);
}

/// Supplier Request
@JsonSerializable()
class SupplierRequest {
  final String name;
  final String? phone;
  final String? email;
  final String? address;

  SupplierRequest({
    required this.name,
    this.phone,
    this.email,
    this.address,
  });

  factory SupplierRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplierRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierRequestToJson(this);
}

/// Low Stock Product (dashboard)
@JsonSerializable()
class LowStockProduct {
  final int id;
  final String sku;
  final String name;
  @JsonKey(name: 'current_stock')
  final double currentStock;
  @JsonKey(name: 'min_stock')
  final double minStock;
  final String unit;

  LowStockProduct({
    required this.id,
    required this.sku,
    required this.name,
    required this.currentStock,
    required this.minStock,
    required this.unit,
  });

  factory LowStockProduct.fromJson(Map<String, dynamic> json) =>
      _$LowStockProductFromJson(json);

  Map<String, dynamic> toJson() => _$LowStockProductToJson(this);

  /// Get shortage amount
  double get shortage => minStock - currentStock;
}
