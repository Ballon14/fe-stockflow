import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/api/product_models.dart';
import '../config/api_config.dart';
import 'api_providers.dart';

/// Categories Controller
class ApiCategoriesController
    extends StateNotifier<AsyncValue<List<Category>>> {
  final Ref _ref;

  ApiCategoriesController(this._ref) : super(const AsyncValue.loading()) {
    refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = _ref.read(categoryRepositoryProvider);
      final response = await repo.getCategories();
      state = AsyncValue.data(response);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<Category?> createCategory(CategoryRequest request) async {
    try {
      final repo = _ref.read(categoryRepositoryProvider);
      final newCategory = await repo.createCategory(request);
      if (newCategory != null) {
        // Optimistic update or refresh
        await refresh();
        return newCategory;
      }
    } catch (e) {
      // Handle error or rethrow
      rethrow;
    }
    return null;
  }

  Future<void> updateCategory(int id, CategoryRequest request) async {
    try {
      final repo = _ref.read(categoryRepositoryProvider);
      await repo.updateCategory(id, request);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteCategory(int id) async {
    try {
      final repo = _ref.read(categoryRepositoryProvider);
      await repo.deleteCategory(id);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }
}

final apiCategoriesProvider = StateNotifierProvider.autoDispose<
    ApiCategoriesController, AsyncValue<List<Category>>>((ref) {
  return ApiCategoriesController(ref);
});

// Legacy/Hybrid Provider that switches between Firebase (if any) and API
final categoriesProvider = StreamProvider.autoDispose<List<Category>>((ref) {
  // If using API, transform AsyncValue to Stream
  if (ApiConfig.useApiBackend) {
    final asyncState = ref.watch(apiCategoriesProvider);
    return asyncState.when(
      data: (data) => Stream.value(data),
      loading: () => const Stream.empty(), // Or keep previous val
      error: (e, st) => Stream.error(e, st),
    );
  } else {
    // Fallback or empty if no Firebase implementation for categories exists yet
    // Assuming we only use API for categories as per new requirements
    return Stream.value([]);
  }
});
