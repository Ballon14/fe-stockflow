import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/item_service.dart';

import '../models/filter_model.dart';
import '../models/item_model.dart';
import '../models/api/product_models.dart';
import 'api_providers.dart';
import '../config/api_config.dart';
import 'filter_provider.dart';

final itemServiceProvider = Provider<ItemService>((ref) => ItemService());

/// API Items Controller
class ApiItemsController extends StateNotifier<AsyncValue<List<ItemModel>>> {
  final Ref _ref;
  final StreamController<List<ItemModel>> _streamController =
      StreamController.broadcast();

  ApiItemsController(this._ref) : super(const AsyncValue.loading()) {
    refresh();
  }

  // Renamed to avoid StateNotifier override conflict
  Stream<List<ItemModel>> get itemsStream => _streamController.stream;

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final productRepo = _ref.read(productRepositoryProvider);
      // Fetch all products (pagination handling simplified for compatibility)
      final response = await productRepo.getProducts(perPage: 100);

      final items = response.data.map((p) => ItemModel.fromProduct(p)).toList();

      state = AsyncValue.data(items);
      _streamController.add(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> applyFilters(String query, ItemFilter filter) async {
    state = const AsyncValue.loading();
    try {
      final productRepo = _ref.read(productRepositoryProvider);

      // Convert filter model to API parameters
      // Note: Assuming API supports these filters. If not, we might need to filter client-side.
      // For now, let's pass basic params and maybe do client-side filtering if API is limited.

      int? categoryId;
      if (filter.categories != null && filter.categories!.isNotEmpty) {
        categoryId = int.tryParse(filter.categories!.first);
      }

      int? supplierId;
      if (filter.suppliers != null && filter.suppliers!.isNotEmpty) {
        supplierId = int.tryParse(filter.suppliers!.first);
      }

      final response = await productRepo.getProducts(
        search: query.isEmpty ? null : query,
        categoryId: categoryId,
        supplierId: supplierId,
        perPage: 100, // Fetch more if filtering
      );

      var items = response.data.map((p) => ItemModel.fromProduct(p)).toList();

      // Apply client-side filtering for unsupported API filters (e.g. stock range if API doesn't support it yet)
      if (filter.minStock != null || filter.maxStock != null) {
        items = items.where((i) {
          final qty = i.currentStock;
          if (filter.minStock != null && qty < filter.minStock!) return false;
          if (filter.maxStock != null && qty > filter.maxStock!) return false;
          return true;
        }).toList();
      }

      state = AsyncValue.data(items);
      _streamController.add(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addItem(ItemModel item) async {
    try {
      final productRepo = _ref.read(productRepositoryProvider);

      final request = ProductRequest(
        name: item.name,
        sku: item.sku,
        description: '',
        purchasePrice: item.purchasePrice,
        sellingPrice: item.sellingPrice,
        categoryId: item.categoryId ?? 0,
        supplierId: item.supplierId,
        unit: item.uom,
        minStock: item.reorderLevel,
        // currentStock not available in create request usually, but let's see if we removed it from ProductRequest constructor?
        // Checking ProductRequest definition again... it HAS fields for prices but NOT currentStock in constructor optionally?
        // Wait, looking at file output from step 696:
        // ProductRequest constructor: required this.categoryId, this.supplierId, required this.sku, required this.name, this.description, required this.unit, required this.minStock, required this.purchasePrice, required this.sellingPrice, this.isActive
        // It does NOT have currentStock in constructor!
      );

      await productRepo.createProduct(request);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateItem(String id, ItemModel item) async {
    try {
      final productRepo = _ref.read(productRepositoryProvider);
      final productId = int.parse(id);

      final request = ProductRequest(
        name: item.name,
        sku: item.sku,
        description: '',
        purchasePrice: item.purchasePrice,
        sellingPrice: item.sellingPrice,
        categoryId: item.categoryId ?? 0,
        supplierId: item.supplierId,
        unit: item.uom,
        minStock: item.reorderLevel,
      );

      await productRepo.updateProduct(productId, request);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteItem(String id) async {
    try {
      final productRepo = _ref.read(productRepositoryProvider);
      final productId = int.parse(id);
      await productRepo.deleteProduct(productId);
      await refresh();
    } catch (e) {
      rethrow;
    }
  }
}

final apiItemsControllerProvider =
    StateNotifierProvider<ApiItemsController, AsyncValue<List<ItemModel>>>(
        (ref) {
  return ApiItemsController(ref);
});

final itemsStreamProvider = StreamProvider<List<ItemModel>>((ref) {
  if (ApiConfig.useApiBackend) {
    // API Mode: Listen to controller stream
    final controller = ref.watch(apiItemsControllerProvider.notifier);
    return controller.itemsStream;
  }

  // Legacy Firebase Mode
  final itemService = ref.watch(itemServiceProvider);
  return itemService.getItemsStream();
});

final itemsSearchProvider = StateProvider<String>((ref) => '');

final filteredItemsProvider = StreamProvider<List<ItemModel>>((ref) {
  final searchQuery = ref.watch(itemsSearchProvider);
  final filter = ref.watch(filterProvider);

  if (ApiConfig.useApiBackend) {
    final controller = ref.read(apiItemsControllerProvider.notifier);
    // Combine search and filter
    controller.applyFilters(searchQuery, filter);
    return controller.itemsStream;
  }

  // Legacy Firebase Mode
  final itemService = ref.watch(itemServiceProvider);
  return itemService.searchItems(searchQuery).map((items) {
    return filter.apply(items);
  });
});

final itemByIdProvider =
    FutureProvider.autoDispose.family<ItemModel?, String>((ref, itemId) async {
  if (ApiConfig.useApiBackend) {
    try {
      final productRepo = ref.read(productRepositoryProvider);
      // Ensure ID is parsed correctly
      final id = int.tryParse(itemId);
      if (id != null) {
        final product = await productRepo.getProduct(id);
        if (product != null) {
          return ItemModel.fromProduct(product);
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  final itemService = ref.watch(itemServiceProvider);
  return itemService.getItemById(itemId);
});
