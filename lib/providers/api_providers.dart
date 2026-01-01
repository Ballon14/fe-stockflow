import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api/auth_api_service.dart';
import '../services/api/products_api_service.dart';
import '../services/api/categories_api_service.dart';
import '../services/api/suppliers_api_service.dart';
import '../services/api/warehouses_api_service.dart';
import '../services/api/stock_movements_api_service.dart';
import '../services/api/dashboard_api_service.dart';
import '../services/api/users_api_service.dart';
import '../services/api/purchase_orders_api_service.dart';
import '../services/api/sales_orders_api_service.dart';
import '../services/api/stock_adjustments_api_service.dart';
import '../services/token_service.dart';
import '../core/network/dio_client.dart';
import '../repositories/auth_repository.dart';
import '../repositories/product_repository.dart';
import '../repositories/category_repository.dart';
import '../repositories/supplier_repository.dart';
import '../repositories/warehouse_repository.dart';
import '../repositories/stock_repository.dart';
import '../repositories/dashboard_repository.dart';
import '../repositories/purchase_order_repository.dart';
import '../repositories/sales_order_repository.dart';
import '../repositories/stock_adjustment_repository.dart';
import '../repositories/users_repository.dart';

// --- API Service Providers ---

final dioProvider = Provider((ref) => DioClient.instance.dio);

final tokenServiceProvider = Provider((ref) => TokenService());

final authApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return AuthApiService(dio);
});

final productsApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return ProductsApiService(dio);
});

final categoriesApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return CategoriesApiService(dio);
});

final suppliersApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return SuppliersApiService(dio);
});

final warehousesApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return WarehousesApiService(dio);
});

final stockMovementsApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return StockMovementsApiService(dio);
});

final dashboardApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return DashboardApiService(dio);
});

final usersApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return UsersApiService(dio);
});

final purchaseOrdersApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return PurchaseOrdersApiService(dio);
});

final salesOrdersApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return SalesOrdersApiService(dio);
});

final stockAdjustmentsApiServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return StockAdjustmentsApiService(dio);
});

// --- Repository Providers ---

final authRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(authApiServiceProvider);
  final tokenService = ref.watch(tokenServiceProvider);
  return AuthRepository(
    apiService: apiService,
    tokenService: tokenService,
  );
});

final productRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(productsApiServiceProvider);
  return ProductRepository(apiService: apiService);
});

final categoryRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(categoriesApiServiceProvider);
  return CategoryRepository(apiService: apiService);
});

final supplierRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(suppliersApiServiceProvider);
  return SupplierRepository(apiService: apiService);
});

final warehouseRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(warehousesApiServiceProvider);
  return WarehouseRepository(apiService: apiService);
});

final stockRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(stockMovementsApiServiceProvider);
  return StockRepository(apiService: apiService);
});

final dashboardRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(dashboardApiServiceProvider);
  return DashboardRepository(apiService: apiService);
});

final purchaseOrderRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(purchaseOrdersApiServiceProvider);
  return PurchaseOrderRepository(apiService: apiService);
});

final salesOrderRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(salesOrdersApiServiceProvider);
  return SalesOrderRepository(apiService: apiService);
});

final stockAdjustmentRepositoryProvider = Provider((ref) {
  final apiService = ref.watch(stockAdjustmentsApiServiceProvider);
  return StockAdjustmentRepository(apiService: apiService);
});

final usersRepositoryProvider = Provider((ref) {
  final apiService = ref.read(usersApiServiceProvider);
  return UsersRepository(apiService: apiService);
});
