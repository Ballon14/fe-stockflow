import '../services/api/warehouses_api_service.dart';
import '../models/api/warehouse_models.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_response.dart';
import '../utils/app_logger.dart';

class WarehouseRepository {
  late WarehousesApiService _apiService;

  WarehouseRepository({WarehousesApiService? apiService}) {
    _apiService = apiService ?? WarehousesApiService(DioClient.instance.dio);
  }

  /// Get all warehouses
  Future<List<Warehouse>> getWarehouses() async {
    try {
      final response = await _apiService.getWarehouses();
      return response.data ?? [];
    } catch (e) {
      AppLogger.error('Get warehouses failed', 'WarehouseRepository', e);
      rethrow;
    }
  }

  /// Create warehouse
  Future<Warehouse?> createWarehouse(WarehouseRequest request) async {
    try {
      final response = await _apiService.createWarehouse(request);
      return response.data;
    } catch (e) {
      AppLogger.error('Create warehouse failed', 'WarehouseRepository', e);
      rethrow;
    }
  }

  /// Update warehouse
  Future<Warehouse?> updateWarehouse(int id, WarehouseRequest request) async {
    try {
      final response = await _apiService.updateWarehouse(id, request);
      return response.data;
    } catch (e) {
      AppLogger.error('Update warehouse failed', 'WarehouseRepository', e);
      rethrow;
    }
  }

  /// Delete warehouse
  Future<void> deleteWarehouse(int id) async {
    try {
      await _apiService.deleteWarehouse(id);
    } catch (e) {
      AppLogger.error('Delete warehouse failed', 'WarehouseRepository', e);
      rethrow;
    }
  }

  /// Get warehouse stocks
  Future<PaginatedResponse<Stock>> getWarehouseStocks(
    int id, {
    int page = 1,
    int perPage = 15,
    String? search,
  }) async {
    try {
      return await _apiService.getWarehouseStocks(
        id,
        page: page,
        perPage: perPage,
        search: search,
      );
    } catch (e) {
      AppLogger.error('Get warehouse stocks failed', 'WarehouseRepository', e);
      rethrow;
    }
  }
}
