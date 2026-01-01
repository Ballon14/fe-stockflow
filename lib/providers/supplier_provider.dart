import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/api/product_models.dart';
import '../config/api_config.dart';
import 'api_providers.dart';

/// Suppliers Controller
class ApiSuppliersController extends StateNotifier<AsyncValue<List<Supplier>>> {
  final Ref _ref;

  ApiSuppliersController(this._ref) : super(const AsyncValue.loading()) {
    refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = _ref.read(supplierRepositoryProvider);
      final response = await repo.getSuppliers();
      state = AsyncValue.data(response);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<Supplier?> createSupplier(SupplierRequest request) async {
    try {
      final repo = _ref.read(supplierRepositoryProvider);
      final newSupplier = await repo.createSupplier(request);
      if (newSupplier != null) {
        await refresh();
        return newSupplier;
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future<void> updateSupplier(int id, SupplierRequest request) async {
    try {
      final repo = _ref.read(supplierRepositoryProvider);
      await repo.updateSupplier(id, request);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteSupplier(int id) async {
    try {
      final repo = _ref.read(supplierRepositoryProvider);
      await repo.deleteSupplier(id);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }
}

final apiSuppliersProvider = StateNotifierProvider.autoDispose<
    ApiSuppliersController, AsyncValue<List<Supplier>>>((ref) {
  return ApiSuppliersController(ref);
});

final suppliersProvider = StreamProvider.autoDispose<List<Supplier>>((ref) {
  if (ApiConfig.useApiBackend) {
    final asyncState = ref.watch(apiSuppliersProvider);
    return asyncState.when(
      data: (data) => Stream.value(data),
      loading: () => const Stream.empty(),
      error: (e, st) => Stream.error(e, st),
    );
  } else {
    return Stream.value([]);
  }
});
