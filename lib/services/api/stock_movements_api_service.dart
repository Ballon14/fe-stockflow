import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/warehouse_models.dart';
import '../../core/network/api_response.dart';

part 'stock_movements_api_service.g.dart';

@RestApi()
abstract class StockMovementsApiService {
  factory StockMovementsApiService(Dio dio, {String baseUrl}) =
      _StockMovementsApiService;

  /// Get all stock movements
  @GET('/stock-movements')
  Future<PaginatedResponse<StockMovement>> getStockMovements({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('warehouse_id') int? warehouseId,
    @Query('product_id') int? productId,
    @Query('type') String? type,
    @Query('start_date') String? startDate,
    @Query('end_date') String? endDate,
  });

  /// Get stock movement details
  @GET('/stock-movements/{id}')
  Future<ApiResponse<StockMovement>> getStockMovement(@Path('id') int id);

  /// Create stock transfer
  @POST('/stock-movements/transfer')
  Future<ApiResponse<StockMovement>> createTransfer(
    @Body() StockTransferRequest request,
  );
}
