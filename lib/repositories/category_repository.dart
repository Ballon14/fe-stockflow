import '../services/api/categories_api_service.dart';
import '../models/api/product_models.dart';
import '../core/network/dio_client.dart';
import '../utils/app_logger.dart';

class CategoryRepository {
  late CategoriesApiService _apiService;

  CategoryRepository({CategoriesApiService? apiService}) {
    _apiService = apiService ?? CategoriesApiService(DioClient.instance.dio);
  }

  /// Get all categories
  Future<List<Category>> getCategories() async {
    try {
      final response = await _apiService.getCategories();
      return response.data ?? [];
    } catch (e) {
      AppLogger.error('Get categories failed', 'CategoryRepository', e);
      rethrow;
    }
  }

  /// Create category
  Future<Category?> createCategory(CategoryRequest request) async {
    try {
      final response = await _apiService.createCategory(request);
      return response.data;
    } catch (e) {
      AppLogger.error('Create category failed', 'CategoryRepository', e);
      rethrow;
    }
  }

  /// Update category
  Future<Category?> updateCategory(int id, CategoryRequest request) async {
    try {
      final response = await _apiService.updateCategory(id, request);
      return response.data;
    } catch (e) {
      AppLogger.error('Update category failed', 'CategoryRepository', e);
      rethrow;
    }
  }

  /// Delete category
  Future<void> deleteCategory(int id) async {
    try {
      await _apiService.deleteCategory(id);
    } catch (e) {
      AppLogger.error('Delete category failed', 'CategoryRepository', e);
      rethrow;
    }
  }
}
