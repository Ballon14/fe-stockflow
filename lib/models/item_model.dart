import 'package:cloud_firestore/cloud_firestore.dart';
import 'api/product_models.dart';

class ItemModel {
  final String id;
  final String sku;
  final String name;
  final String? barcode;
  final double currentStock;
  final double reorderLevel;
  final String uom;
  final DateTime createdAt;
  final int? categoryId;
  final int? supplierId;
  final double purchasePrice;
  final double sellingPrice;

  ItemModel({
    required this.id,
    required this.sku,
    required this.name,
    this.barcode,
    required this.reorderLevel,
    required this.uom,
    required this.createdAt,
    this.currentStock = 0,
    this.categoryId,
    this.supplierId,
    this.purchasePrice = 0,
    this.sellingPrice = 0,
  });

  factory ItemModel.fromFirestore(Map<String, dynamic> data, String id) {
    return ItemModel(
      id: id,
      sku: data['sku'] ?? '',
      name: data['name'] ?? '',
      barcode: data['barcode'],
      reorderLevel: (data['reorderLevel'] ?? 0).toDouble(),
      uom: data['uom'] ?? 'pcs',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      currentStock: (data['currentStock'] ?? 0).toDouble(),
      purchasePrice: (data['purchasePrice'] ?? 0).toDouble(),
      sellingPrice: (data['sellingPrice'] ?? 0).toDouble(),
    );
  }

  factory ItemModel.fromProduct(Product product) {
    return ItemModel(
      id: product.id.toString(),
      sku: product.sku,
      name: product.name,
      barcode: product.sku, // Use SKU as barcode fallback
      reorderLevel: product.minStock,
      uom: product.unit,
      createdAt: product.createdAt != null
          ? DateTime.tryParse(product.createdAt!) ?? DateTime.now()
          : DateTime.now(),
      currentStock: product.currentStock ?? 0,
      categoryId: product.categoryId,
      supplierId: product.supplierId,
      purchasePrice: product.purchasePrice,
      sellingPrice: product.sellingPrice,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'sku': sku,
      'name': name,
      'barcode': barcode,
      'reorderLevel': reorderLevel,
      'uom': uom,
      'createdAt': Timestamp.fromDate(createdAt),
      'currentStock': currentStock,
      'purchasePrice': purchasePrice,
      'sellingPrice': sellingPrice,
    };
  }

  ItemModel copyWith({
    String? id,
    String? sku,
    String? name,
    String? barcode,
    double? reorderLevel,
    String? uom,
    DateTime? createdAt,
    double? currentStock,
    int? categoryId,
    int? supplierId,
    double? purchasePrice,
    double? sellingPrice,
  }) {
    return ItemModel(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      barcode: barcode ?? this.barcode,
      reorderLevel: reorderLevel ?? this.reorderLevel,
      uom: uom ?? this.uom,
      createdAt: createdAt ?? this.createdAt,
      currentStock: currentStock ?? this.currentStock,
      categoryId: categoryId ?? this.categoryId,
      supplierId: supplierId ?? this.supplierId,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
    );
  }
}
