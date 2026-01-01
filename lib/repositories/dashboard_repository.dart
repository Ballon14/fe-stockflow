import '../services/api/dashboard_api_service.dart';
import '../models/api/dashboard_models.dart';
import '../models/api/product_models.dart';
import '../core/network/dio_client.dart';
import '../utils/app_logger.dart';

class DashboardRepository {
  late DashboardApiService _apiService;

  DashboardRepository({DashboardApiService? apiService}) {
    _apiService = apiService ?? DashboardApiService(DioClient.instance.dio);
  }

  /// Get dashboard statistics
  Future<DashboardStats?> getStats() async {
    try {
      final response = await _apiService.getStats();
      return response.data;
    } catch (e) {
      AppLogger.error('Get dashboard stats failed', 'DashboardRepository', e);
      rethrow;
    }
  }

  /// Get recent movements
  Future<List<RecentMovement>> getRecentMovements() async {
    try {
      final response = await _apiService.getRecentMovements();
      return response.data ?? [];
    } catch (e) {
      AppLogger.error('Get recent movements failed', 'DashboardRepository', e);
      rethrow;
    }
  }

  /// Get top low stock products
  Future<List<LowStockProduct>> getLowStockProducts() async {
    try {
      final response = await _apiService.getLowStockProducts();
      return response.data ?? [];
    } catch (e) {
      AppLogger.error(
          'Get low stock products failed', 'DashboardRepository', e);
      rethrow;
    }
  }
}
