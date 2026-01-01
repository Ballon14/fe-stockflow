import 'dart:io';

import '../services/api/products_api_service.dart';
import '../models/api/product_models.dart';
import '../models/api/warehouse_models.dart';
import '../core/network/dio_client.dart';
import '../utils/app_logger.dart';
import '../core/network/api_response.dart';

class ProductRepository {
  late ProductsApiService _apiService;

  ProductRepository({ProductsApiService? apiService}) {
    _apiService = apiService ?? ProductsApiService(DioClient.instance.dio);
  }

  /// Get products with pagination and filtering
  Future<PaginatedResponse<Product>> getProducts({
    int page = 1,
    int perPage = 15,
    String? search,
    int? categoryId,
    int? supplierId,
    bool? isActive = true,
  }) async {
    try {
      return await _apiService.getProducts(
        page: page,
        perPage: perPage,
        search: search,
        categoryId: categoryId,
        supplierId: supplierId,
        isActive: isActive,
      );
    } catch (e) {
      AppLogger.error('Get products failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Get single product by ID
  Future<Product?> getProduct(int id) async {
    try {
      final response = await _apiService.getProduct(id);
      return response.data;
    } catch (e) {
      AppLogger.error('Get product details failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Create new product
  Future<Product?> createProduct(ProductRequest request) async {
    try {
      final response = await _apiService.createProduct(request);
      return response.data;
    } catch (e) {
      AppLogger.error('Create product failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Update product
  Future<Product?> updateProduct(int id, ProductRequest request) async {
    try {
      final response = await _apiService.updateProduct(id, request);
      return response.data;
    } catch (e) {
      AppLogger.error('Update product failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Delete product
  Future<void> deleteProduct(int id) async {
    try {
      await _apiService.deleteProduct(id);
    } catch (e) {
      AppLogger.error('Delete product failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Get low stock products
  Future<List<LowStockProduct>> getLowStockProducts() async {
    try {
      final response = await _apiService.getLowStockProducts();
      return response.data ?? [];
    } catch (e) {
      AppLogger.error('Get low stock products failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Get product stock history
  Future<List<StockMovement>> getProductStockHistory(int id) async {
    try {
      final response = await _apiService.getProductStockHistory(id);
      return response.data ?? [];
    } catch (e) {
      AppLogger.error('Get stock history failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Upload product image
  Future<Product?> uploadImage(int id, File imageFile) async {
    try {
      final response = await _apiService.uploadProductImage(id, imageFile);
      return response.data;
    } catch (e) {
      AppLogger.error('Upload image failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Get QR Code SVG content
  Future<String> getQrCode(int id) async {
    try {
      return await _apiService.getQrCode(id);
    } catch (e) {
      AppLogger.error('Get QR code failed', 'ProductRepository', e);
      rethrow;
    }
  }

  /// Scan QR Code
  Future<Product?> scanQrCode(String code) async {
    try {
      final response = await _apiService.scanQrCode(code);
      return response.data;
    } catch (e) {
      AppLogger.error('Scan QR code failed', 'ProductRepository', e);
      rethrow;
    }
  }
}
