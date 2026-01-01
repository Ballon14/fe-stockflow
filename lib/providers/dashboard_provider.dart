import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/api/dashboard_models.dart';
import '../models/api/product_models.dart';
import '../config/api_config.dart';
import 'api_providers.dart';

/// Dashboard Stats Provider
final dashboardStatsProvider =
    FutureProvider.autoDispose<DashboardStats?>((ref) async {
  if (ApiConfig.useApiBackend) {
    final repo = ref.watch(dashboardRepositoryProvider);
    return await repo.getStats();
  }
  // Fallback for non-API mode? Or return null/custom stats
  return null;
});

/// Recent Movements Provider
final recentMovementsProvider =
    FutureProvider.autoDispose<List<RecentMovement>>((ref) async {
  if (ApiConfig.useApiBackend) {
    final repo = ref.watch(dashboardRepositoryProvider);
    return await repo.getRecentMovements();
  }
  return [];
});

/// Low Stock Products Provider
final lowStockProductsProvider =
    FutureProvider.autoDispose<List<LowStockProduct>>((ref) async {
  if (ApiConfig.useApiBackend) {
    final repo = ref.watch(dashboardRepositoryProvider);
    return await repo.getLowStockProducts();
  }
  return [];
});
