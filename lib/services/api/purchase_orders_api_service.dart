import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/order_models.dart';
import '../../core/network/api_response.dart';

part 'purchase_orders_api_service.g.dart';

@RestApi()
abstract class PurchaseOrdersApiService {
  factory PurchaseOrdersApiService(Dio dio, {String baseUrl}) =
      _PurchaseOrdersApiService;

  /// Get all purchase orders (paginated)
  @GET('/purchase-orders')
  Future<PaginatedResponse<PurchaseOrder>> getPurchaseOrders({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
    @Query('status') String? status,
    @Query('supplier_id') int? supplierId,
    @Query('warehouse_id') int? warehouseId,
    @Query('date_from') String? dateFrom,
    @Query('date_to') String? dateTo,
  });

  /// Create new purchase order
  @POST('/purchase-orders')
  Future<ApiResponse<PurchaseOrder>> createPurchaseOrder(
      @Body() PurchaseOrderRequest request);

  /// Get purchase order details
  @GET('/purchase-orders/{id}')
  Future<ApiResponse<PurchaseOrder>> getPurchaseOrder(@Path('id') int id);

  /// Update purchase order
  @PUT('/purchase-orders/{id}')
  Future<ApiResponse<PurchaseOrder>> updatePurchaseOrder(
    @Path('id') int id,
    @Body() PurchaseOrderRequest request,
  );

  /// Delete purchase order
  @DELETE('/purchase-orders/{id}')
  Future<void> deletePurchaseOrder(@Path('id') int id);

  /// Mark purchase order as ordered
  @POST('/purchase-orders/{id}/order')
  Future<ApiResponse<PurchaseOrder>> markAsOrdered(@Path('id') int id);

  /// Mark purchase order as received (full or partial support depends on backend, assuming full for now or custom logic)
  @POST('/purchase-orders/{id}/receive')
  Future<ApiResponse<PurchaseOrder>> markAsReceived(@Path('id') int id);

  /// Cancel purchase order
  @POST('/purchase-orders/{id}/cancel')
  Future<ApiResponse<PurchaseOrder>> cancelPurchaseOrder(@Path('id') int id);
}
