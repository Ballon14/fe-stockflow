import 'package:dio/dio.dart';
import '../services/api/purchase_orders_api_service.dart';
import '../models/api/order_models.dart';
import '../core/network/api_response.dart';
import '../core/errors/api_exceptions.dart';
import '../utils/app_logger.dart';
import '../core/network/api_interceptors.dart'; // Fixed: Added missing import

class PurchaseOrderRepository {
  final PurchaseOrdersApiService _apiService;

  PurchaseOrderRepository({required PurchaseOrdersApiService apiService})
      : _apiService = apiService;

  Future<PaginatedResponse<PurchaseOrder>> getPurchaseOrders({
    int page = 1,
    int perPage = 15,
    String? search,
    String? status,
    int? supplierId,
    int? warehouseId,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      return await _apiService.getPurchaseOrders(
        page: page,
        perPage: perPage,
        search: search,
        status: status,
        supplierId: supplierId,
        warehouseId: warehouseId,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Get purchase orders failed',
          e.toString()); // Fixed: Convert error to string
      rethrow;
    }
  }

  Future<PurchaseOrder> getPurchaseOrder(int id) async {
    try {
      final response = await _apiService.getPurchaseOrder(id);
      if (response.data == null) {
        throw NotFoundException(message: 'Purchase order not found');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Get purchase order details failed',
          e.toString()); // Fixed: Convert error to string
      rethrow;
    }
  }

  Future<PurchaseOrder> createPurchaseOrder(
      PurchaseOrderRequest request) async {
    try {
      final response = await _apiService.createPurchaseOrder(request);
      if (response.data == null) {
        throw ServerException(message: 'Failed to create purchase order');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Create purchase order failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<PurchaseOrder> updatePurchaseOrder(
      int id, PurchaseOrderRequest request) async {
    try {
      final response = await _apiService.updatePurchaseOrder(id, request);
      if (response.data == null) {
        throw ServerException(message: 'Failed to update purchase order');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Update purchase order failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<void> deletePurchaseOrder(int id) async {
    try {
      await _apiService.deletePurchaseOrder(id);
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Delete purchase order failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<PurchaseOrder> markAsOrdered(int id) async {
    try {
      final response = await _apiService.markAsOrdered(id);
      if (response.data == null) {
        throw ServerException(message: 'Failed to mark PO as ordered');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Mark as ordered failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<PurchaseOrder> markAsReceived(int id) async {
    try {
      final response = await _apiService.markAsReceived(id);
      if (response.data == null) {
        throw ServerException(message: 'Failed to mark PO as received');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Mark as received failed', e.toString()); // Fixed
      rethrow;
    }
  }

  Future<PurchaseOrder> cancelPurchaseOrder(int id) async {
    try {
      final response = await _apiService.cancelPurchaseOrder(id);
      if (response.data == null) {
        throw ServerException(message: 'Failed to cancel purchase order');
      }
      return response.data!;
    } on DioException catch (e) {
      throw ErrorInterceptor.handleError(e);
    } catch (e) {
      AppLogger.error('Cancel purchase order failed', e.toString()); // Fixed
      rethrow;
    }
  }
}
