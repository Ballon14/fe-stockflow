import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/product_models.dart';
import '../../core/network/api_response.dart';

part 'suppliers_api_service.g.dart';

@RestApi()
abstract class SuppliersApiService {
  factory SuppliersApiService(Dio dio, {String baseUrl}) = _SuppliersApiService;

  /// Get all suppliers
  @GET('/suppliers')
  Future<ApiResponse<List<Supplier>>> getSuppliers();

  /// Create supplier
  @POST('/suppliers')
  Future<ApiResponse<Supplier>> createSupplier(@Body() SupplierRequest request);

  /// Get supplier details
  @GET('/suppliers/{id}')
  Future<ApiResponse<Supplier>> getSupplier(@Path('id') int id);

  /// Update supplier
  @PUT('/suppliers/{id}')
  Future<ApiResponse<Supplier>> updateSupplier(
    @Path('id') int id,
    @Body() SupplierRequest request,
  );

  /// Delete supplier
  @DELETE('/suppliers/{id}')
  Future<void> deleteSupplier(@Path('id') int id);
}
