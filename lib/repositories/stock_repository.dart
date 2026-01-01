import '../services/api/stock_movements_api_service.dart';
import '../models/api/warehouse_models.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_response.dart';
import '../utils/app_logger.dart';

class StockRepository {
  late StockMovementsApiService _apiService;

  StockRepository({StockMovementsApiService? apiService}) {
    _apiService =
        apiService ?? StockMovementsApiService(DioClient.instance.dio);
  }

  /// Get stock movements history with filters
  Future<PaginatedResponse<StockMovement>> getStockMovements({
    int page = 1,
    int perPage = 15,
    int? warehouseId,
    int? productId,
    String? type, // 'IN', 'OUT', 'TRANSFER', 'ADJUSTMENT'
    String? startDate,
    String? endDate,
  }) async {
    try {
      return await _apiService.getStockMovements(
        page: page,
        perPage: perPage,
        warehouseId: warehouseId,
        productId: productId,
        type: type,
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      AppLogger.error('Get stock movements failed', 'StockRepository', e);
      rethrow;
    }
  }

  /// Get movement details
  Future<StockMovement?> getStockMovement(int id) async {
    try {
      final response = await _apiService.getStockMovement(id);
      return response.data;
    } catch (e) {
      AppLogger.error('Get movement details failed', 'StockRepository', e);
      rethrow;
    }
  }

  /// Create stock transfer between warehouses
  Future<StockMovement?> createTransfer({
    required int productId,
    required int fromWarehouseId,
    required int toWarehouseId,
    required double quantity,
    String? notes,
  }) async {
    try {
      final request = StockTransferRequest(
        productId: productId,
        fromWarehouseId: fromWarehouseId,
        toWarehouseId: toWarehouseId,
        quantity: quantity,
        notes: notes,
      );

      final response = await _apiService.createTransfer(request);
      return response.data;
    } catch (e) {
      AppLogger.error('Create transfer failed', 'StockRepository', e);
      rethrow;
    }
  }
}
