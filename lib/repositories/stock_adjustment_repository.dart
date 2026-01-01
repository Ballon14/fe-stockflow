import 'package:dio/dio.dart';
import '../services/api/stock_adjustments_api_service.dart';
import '../models/api/warehouse_models.dart';
import '../core/network/api_response.dart';
import '../core/errors/api_exceptions.dart';
import '../utils/app_logger.dart';
import '../core/network/api_interceptors.dart';

class StockAdjustmentRepository {
  final StockAdjustmentsApiService _apiService;

  StockAdjustmentRepository({required StockAdjustmentsApiService apiService})
      : _apiService = apiService;

  Future<PaginatedResponse<StockAdjustment>> getStockAdjustments({
    int page = 1,
    int perPage = 15,
    int? productId,
    int? warehouseId,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      return await _apiService.getStockAdjustments(
        page: page,
        perPage: perPage,
        productId: productId,
        warehouseId: warehouseId,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Get stock adjustments failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<StockAdjustment> getStockAdjustment(int id) async {
    try {
      final response = await _apiService.getStockAdjustment(id);
      if (response.data == null) {
        throw NotFoundException(message: 'Stock adjustment not found');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error(
          'Get stock adjustment details failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<StockAdjustment> createStockAdjustment(
      StockAdjustmentRequest request) async {
    try {
      final response = await _apiService.createStockAdjustment(request);
      if (response.data == null) {
        throw ServerException(message: 'Failed to create stock adjustment');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Create stock adjustment failed', e.toString()); // Fixed
      rethrow;
    }
  }
}
