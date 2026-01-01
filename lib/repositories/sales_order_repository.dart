import 'package:dio/dio.dart';
import '../services/api/sales_orders_api_service.dart';
import '../models/api/order_models.dart';
import '../core/network/api_response.dart';
import '../core/errors/api_exceptions.dart';
import '../utils/app_logger.dart';
import '../core/network/api_interceptors.dart';

class SalesOrderRepository {
  final SalesOrdersApiService _apiService;

  SalesOrderRepository({required SalesOrdersApiService apiService})
      : _apiService = apiService;

  Future<PaginatedResponse<SalesOrder>> getSalesOrders({
    int page = 1,
    int perPage = 15,
    String? search,
    String? status,
    int? warehouseId,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      return await _apiService.getSalesOrders(
        page: page,
        perPage: perPage,
        search: search,
        status: status,
        warehouseId: warehouseId,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Get sales orders failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<SalesOrder> getSalesOrder(int id) async {
    try {
      final response = await _apiService.getSalesOrder(id);
      if (response.data == null) {
        throw NotFoundException(message: 'Sales order not found');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Get sales order details failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<SalesOrder> createSalesOrder(SalesOrderRequest request) async {
    try {
      final response = await _apiService.createSalesOrder(request);
      if (response.data == null) {
        throw ServerException(message: 'Failed to create sales order');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Create sales order failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<SalesOrder> updateSalesOrder(int id, SalesOrderRequest request) async {
    try {
      final response = await _apiService.updateSalesOrder(id, request);
      if (response.data == null) {
        throw ServerException(message: 'Failed to update sales order');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Update sales order failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<void> deleteSalesOrder(int id) async {
    try {
      await _apiService.deleteSalesOrder(id);
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Delete sales order failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<SalesOrder> updateStatus(int id, String status) async {
    try {
      final response = await _apiService.updateStatus(id, status);
      if (response.data == null) {
        throw ServerException(message: 'Failed to update status');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Update status failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<SalesOrder> cancelSalesOrder(int id) async {
    try {
      final response = await _apiService.cancelSalesOrder(id);
      if (response.data == null) {
        throw ServerException(message: 'Failed to cancel sales order');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Cancel sales order failed', e.toString()); // Fixed
      rethrow;
    }
  }
}
