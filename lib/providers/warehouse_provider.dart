import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/api/warehouse_models.dart';
import '../config/api_config.dart';
import 'api_providers.dart';

/// Warehouses Controller
class ApiWarehousesController
    extends StateNotifier<AsyncValue<List<Warehouse>>> {
  final Ref _ref;

  ApiWarehousesController(this._ref) : super(const AsyncValue.loading()) {
    refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = _ref.read(warehouseRepositoryProvider);
      final response = await repo.getWarehouses();
      state = AsyncValue.data(response);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<Warehouse?> createWarehouse(WarehouseRequest request) async {
    try {
      final repo = _ref.read(warehouseRepositoryProvider);
      final newWarehouse = await repo.createWarehouse(request);
      if (newWarehouse != null) {
        await refresh();
        return newWarehouse;
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future<void> updateWarehouse(int id, WarehouseRequest request) async {
    try {
      final repo = _ref.read(warehouseRepositoryProvider);
      await repo.updateWarehouse(id, request);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteWarehouse(int id) async {
    try {
      final repo = _ref.read(warehouseRepositoryProvider);
      await repo.deleteWarehouse(id);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }
}

final apiWarehousesProvider = StateNotifierProvider.autoDispose<
    ApiWarehousesController, AsyncValue<List<Warehouse>>>((ref) {
  return ApiWarehousesController(ref);
});

final warehousesProvider = StreamProvider.autoDispose<List<Warehouse>>((ref) {
  if (ApiConfig.useApiBackend) {
    final asyncState = ref.watch(apiWarehousesProvider);
    return asyncState.when(
      data: (data) => Stream.value(data),
      loading: () => const Stream.empty(),
      error: (e, st) => Stream.error(e, st),
    );
  } else {
    return Stream.value([]);
  }
});
