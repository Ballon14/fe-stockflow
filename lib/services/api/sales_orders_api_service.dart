import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/order_models.dart';
import '../../core/network/api_response.dart';

part 'sales_orders_api_service.g.dart';

@RestApi()
abstract class SalesOrdersApiService {
  factory SalesOrdersApiService(Dio dio, {String baseUrl}) =
      _SalesOrdersApiService;

  /// Get all sales orders (paginated)
  @GET('/sales-orders')
  Future<PaginatedResponse<SalesOrder>> getSalesOrders({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
    @Query('status') String? status,
    @Query('warehouse_id') int? warehouseId,
    @Query('date_from') String? dateFrom,
    @Query('date_to') String? dateTo,
  });

  /// Create new sales order
  @POST('/sales-orders')
  Future<ApiResponse<SalesOrder>> createSalesOrder(
      @Body() SalesOrderRequest request);

  /// Get sales order details
  @GET('/sales-orders/{id}')
  Future<ApiResponse<SalesOrder>> getSalesOrder(@Path('id') int id);

  /// Update sales order
  @PUT('/sales-orders/{id}')
  Future<ApiResponse<SalesOrder>> updateSalesOrder(
    @Path('id') int id,
    @Body() SalesOrderRequest request,
  );

  /// Delete sales order
  @DELETE('/sales-orders/{id}')
  Future<void> deleteSalesOrder(@Path('id') int id);

  /// Update sales order status
  @POST('/sales-orders/{id}/status')
  Future<ApiResponse<SalesOrder>> updateStatus(
    @Path('id') int id,
    @Field('status') String status,
  );

  /// Cancel sales order
  @POST('/sales-orders/{id}/cancel')
  Future<ApiResponse<SalesOrder>> cancelSalesOrder(@Path('id') int id);
}
