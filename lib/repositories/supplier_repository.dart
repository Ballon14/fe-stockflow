import '../services/api/suppliers_api_service.dart';
import '../models/api/product_models.dart';
import '../core/network/dio_client.dart';
import '../utils/app_logger.dart';

class SupplierRepository {
  late SuppliersApiService _apiService;

  SupplierRepository({SuppliersApiService? apiService}) {
    _apiService = apiService ?? SuppliersApiService(DioClient.instance.dio);
  }

  /// Get all suppliers
  Future<List<Supplier>> getSuppliers() async {
    try {
      final response = await _apiService.getSuppliers();
      return response.data ?? [];
    } catch (e) {
      AppLogger.error('Get suppliers failed', 'SupplierRepository', e);
      rethrow;
    }
  }

  /// Create supplier
  Future<Supplier?> createSupplier(SupplierRequest request) async {
    try {
      final response = await _apiService.createSupplier(request);
      return response.data;
    } catch (e) {
      AppLogger.error('Create supplier failed', 'SupplierRepository', e);
      rethrow;
    }
  }

  /// Update supplier
  Future<Supplier?> updateSupplier(int id, SupplierRequest request) async {
    try {
      final response = await _apiService.updateSupplier(id, request);
      return response.data;
    } catch (e) {
      AppLogger.error('Update supplier failed', 'SupplierRepository', e);
      rethrow;
    }
  }

  /// Delete supplier
  Future<void> deleteSupplier(int id) async {
    try {
      await _apiService.deleteSupplier(id);
    } catch (e) {
      AppLogger.error('Delete supplier failed', 'SupplierRepository', e);
      rethrow;
    }
  }
}
