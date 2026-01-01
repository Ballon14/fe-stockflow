import 'dart:io';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/product_models.dart';
import '../../models/api/warehouse_models.dart';
import '../../core/network/api_response.dart';

part 'products_api_service.g.dart';

@RestApi()
abstract class ProductsApiService {
  factory ProductsApiService(Dio dio, {String baseUrl}) = _ProductsApiService;

  /// Get all products (paginated)
  @GET('/products')
  Future<PaginatedResponse<Product>> getProducts({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
    @Query('category_id') int? categoryId,
    @Query('supplier_id') int? supplierId,
    @Query('is_active') bool? isActive,
  });

  /// Create new product
  @POST('/products')
  Future<ApiResponse<Product>> createProduct(@Body() ProductRequest request);

  /// Get product details
  @GET('/products/{id}')
  Future<ApiResponse<Product>> getProduct(@Path('id') int id);

  /// Update product
  @PUT('/products/{id}')
  Future<ApiResponse<Product>> updateProduct(
    @Path('id') int id,
    @Body() ProductRequest request,
  );

  /// Delete product
  @DELETE('/products/{id}')
  Future<void> deleteProduct(@Path('id') int id);

  /// Get low stock products
  @GET('/products-low-stock')
  Future<ApiResponse<List<LowStockProduct>>> getLowStockProducts();

  /// Get product stock history
  @GET('/products/{id}/stock-history')
  Future<ApiResponse<List<StockMovement>>> getProductStockHistory(
    @Path('id') int id,
  );

  /// Upload product image
  @POST('/products/{id}/upload-image')
  @MultiPart()
  Future<ApiResponse<Product>> uploadProductImage(
    @Path('id') int id,
    @Part(name: 'image') File image,
  );

  /// Get QR Code (SVG)
  @GET('/products/{id}/qr-code')
  Future<String> getQrCode(@Path('id') int id);

  /// Scan QR Code to lookup product
  @POST('/products/scan-qr')
  Future<ApiResponse<Product>> scanQrCode(@Field('code') String code);
}
