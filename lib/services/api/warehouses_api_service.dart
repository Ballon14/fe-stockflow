import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/warehouse_models.dart';
import '../../core/network/api_response.dart';

part 'warehouses_api_service.g.dart';

@RestApi()
abstract class WarehousesApiService {
  factory WarehousesApiService(Dio dio, {String baseUrl}) =
      _WarehousesApiService;

  /// Get all warehouses
  @GET('/warehouses')
  Future<ApiResponse<List<Warehouse>>> getWarehouses();

  /// Create warehouse
  @POST('/warehouses')
  Future<ApiResponse<Warehouse>> createWarehouse(
      @Body() WarehouseRequest request);

  /// Get warehouse details
  @GET('/warehouses/{id}')
  Future<ApiResponse<Warehouse>> getWarehouse(@Path('id') int id);

  /// Update warehouse
  @PUT('/warehouses/{id}')
  Future<ApiResponse<Warehouse>> updateWarehouse(
    @Path('id') int id,
    @Body() WarehouseRequest request,
  );

  /// Delete warehouse
  @DELETE('/warehouses/{id}')
  Future<void> deleteWarehouse(@Path('id') int id);

  /// Get warehouse stocks
  @GET('/warehouses/{id}/stocks')
  Future<PaginatedResponse<Stock>> getWarehouseStocks(
    @Path('id') int id, {
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
  });
}
