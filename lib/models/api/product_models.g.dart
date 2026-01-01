// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      id: (json['id'] as num).toInt(),
      categoryId: (json['category_id'] as num).toInt(),
      supplierId: (json['supplier_id'] as num?)?.toInt(),
      sku: json['sku'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      unit: json['unit'] as String,
      minStock: (json['min_stock'] as num).toDouble(),
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      sellingPrice: (json['selling_price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      currentStock: (json['current_stock'] as num?)?.toDouble(),
      stockValue: (json['stock_value'] as num?)?.toDouble(),
      category: json['category'] == null
          ? null
          : Category.fromJson(json['category'] as Map<String, dynamic>),
      supplier: json['supplier'] == null
          ? null
          : Supplier.fromJson(json['supplier'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'supplier_id': instance.supplierId,
      'sku': instance.sku,
      'name': instance.name,
      'description': instance.description,
      'unit': instance.unit,
      'min_stock': instance.minStock,
      'purchase_price': instance.purchasePrice,
      'selling_price': instance.sellingPrice,
      'image_url': instance.imageUrl,
      'is_active': instance.isActive,
      'current_stock': instance.currentStock,
      'stock_value': instance.stockValue,
      'category': instance.category,
      'supplier': instance.supplier,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

ProductRequest _$ProductRequestFromJson(Map<String, dynamic> json) =>
    ProductRequest(
      categoryId: (json['category_id'] as num).toInt(),
      supplierId: (json['supplier_id'] as num?)?.toInt(),
      sku: json['sku'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      unit: json['unit'] as String,
      minStock: (json['min_stock'] as num).toDouble(),
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      sellingPrice: (json['selling_price'] as num).toDouble(),
      isActive: json['is_active'] as bool?,
    );

Map<String, dynamic> _$ProductRequestToJson(ProductRequest instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'supplier_id': instance.supplierId,
      'sku': instance.sku,
      'name': instance.name,
      'description': instance.description,
      'unit': instance.unit,
      'min_stock': instance.minStock,
      'purchase_price': instance.purchasePrice,
      'selling_price': instance.sellingPrice,
      'is_active': instance.isActive,
    };

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
      productsCount: (json['products_count'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'products_count': instance.productsCount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

CategoryRequest _$CategoryRequestFromJson(Map<String, dynamic> json) =>
    CategoryRequest(
      name: json['name'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$CategoryRequestToJson(CategoryRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
    };

Supplier _$SupplierFromJson(Map<String, dynamic> json) => Supplier(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      productsCount: (json['products_count'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$SupplierToJson(Supplier instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
      'products_count': instance.productsCount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

SupplierRequest _$SupplierRequestFromJson(Map<String, dynamic> json) =>
    SupplierRequest(
      name: json['name'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$SupplierRequestToJson(SupplierRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
    };

LowStockProduct _$LowStockProductFromJson(Map<String, dynamic> json) =>
    LowStockProduct(
      id: (json['id'] as num).toInt(),
      sku: json['sku'] as String,
      name: json['name'] as String,
      currentStock: (json['current_stock'] as num).toDouble(),
      minStock: (json['min_stock'] as num).toDouble(),
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$LowStockProductToJson(LowStockProduct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'name': instance.name,
      'current_stock': instance.currentStock,
      'min_stock': instance.minStock,
      'unit': instance.unit,
    };
