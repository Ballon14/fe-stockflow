import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/warehouse_models.dart';
import '../../core/network/api_response.dart';

part 'stock_adjustments_api_service.g.dart';

@RestApi()
abstract class StockAdjustmentsApiService {
  factory StockAdjustmentsApiService(Dio dio, {String baseUrl}) =
      _StockAdjustmentsApiService;

  /// Get all stock adjustments (paginated)
  @GET('/stock-adjustments')
  Future<PaginatedResponse<StockAdjustment>> getStockAdjustments({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('product_id') int? productId,
    @Query('warehouse_id') int? warehouseId,
    @Query('date_from') String? dateFrom,
    @Query('date_to') String? dateTo,
  });

  /// Create new stock adjustment
  @POST('/stock-adjustments')
  Future<ApiResponse<StockAdjustment>> createStockAdjustment(
      @Body() StockAdjustmentRequest request);

  /// Get stock adjustment details
  @GET('/stock-adjustments/{id}')
  Future<ApiResponse<StockAdjustment>> getStockAdjustment(@Path('id') int id);
}
