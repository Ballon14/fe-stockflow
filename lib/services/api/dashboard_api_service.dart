import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/dashboard_models.dart';
import '../../models/api/product_models.dart';
import '../../core/network/api_response.dart';

part 'dashboard_api_service.g.dart';

@RestApi()
abstract class DashboardApiService {
  factory DashboardApiService(Dio dio, {String baseUrl}) = _DashboardApiService;

  /// Get dashboard statistics
  @GET('/dashboard/stats')
  Future<ApiResponse<DashboardStats>> getStats();

  /// Get recent movements for dashboard
  @GET('/dashboard/recent-movements')
  Future<ApiResponse<List<RecentMovement>>> getRecentMovements();

  /// Get top low stock products
  @GET('/dashboard/low-stock-products')
  Future<ApiResponse<List<LowStockProduct>>> getLowStockProducts();
}
