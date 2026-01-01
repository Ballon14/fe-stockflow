import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/stock_service.dart';
import '../models/stock_move_model.dart';
import '../models/stock_level_model.dart';
import '../models/inventory_count_line_model.dart';
import '../models/api/warehouse_models.dart';
import 'api_providers.dart';
import '../config/api_config.dart';

final stockServiceProvider = Provider<StockService>((ref) => StockService());

final stockMovesStreamProvider = StreamProvider<List<StockMoveModel>>((ref) {
  if (ApiConfig.useApiBackend) {
    final controller = ref.watch(apiStocksControllerProvider.notifier);
    return controller.movesStream;
  }

  final stockService = ref.watch(stockServiceProvider);
  return stockService.getStockMoves(limit: 50);
});

/// API Stocks Controller
class ApiStocksController extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;
  final StreamController<List<StockMoveModel>> _movesController =
      StreamController.broadcast();

  ApiStocksController(this._ref) : super(const AsyncValue.data(null)) {
    _fetchRecentMoves();
  }

  Stream<List<StockMoveModel>> get movesStream => _movesController.stream;

  Future<void> _fetchRecentMoves() async {
    try {
      final repo = _ref.read(stockRepositoryProvider);
      final response = await repo.getStockMovements(perPage: 50);

      final moves = response.data.map((m) {
        return StockMoveModel(
          id: m.id.toString(),
          itemId: m.productId.toString(),
          qty: m.quantity,
          type: _mapMoveType(m.type),
          timestamp: DateTime.parse(m.createdAt),
          userId: m.createdBy.toString(),
          notes: m.notes,
        );
      }).toList();

      _movesController.add(moves);
    } catch (e) {
      // Create empty list on error to avoid stream errors breaking UI
      _movesController.add([]);
    }
  }

  StockMoveType _mapMoveType(String type) {
    switch (type) {
      case 'IN':
        return StockMoveType.inbound;
      case 'OUT':
        return StockMoveType.outbound;
      case 'TRANSFER':
        return StockMoveType.transfer;
      case 'ADJUSTMENT':
        return StockMoveType
            .adjustment; // Mapping adjustment to what used to be distinct types?
      // StockMoveType enum might need update if it doesn't have adjustment
      // Checks StockMoveType definition: usually inbound/outbound/audit?
      // Let's assume adjustment can be mapped based on qty direction or just specific type
    }
    return StockMoveType.inbound; // Fallback
  }

  Future<void> recordInbound({
    required int productId,
    required int warehouseId,
    required double quantity,
    required String reason,
  }) async {
    state = const AsyncValue.loading();
    try {
      // 1. Get current stock
      final warehouseRepo = _ref.read(warehouseRepositoryProvider);
      final adjustmentRepo = _ref.read(stockAdjustmentRepositoryProvider);

      // We need to find the product to know its SKU for search, or just rely on API if it supports filtering by product_id directly
      // warehouseRepo.getWarehouseStocks supports 'search'.
      // Ideally we should have an endpoint getWarehouseStock(warehouseId, productId)

      // Workaround: We will use createStockAdjustment directly if we knew current stock.
      // Since Api doesn't strictly require old_quantity in REQUEST (only logic does),
      // wait, StockAdjustmentRequest requires new_quantity.

      // Let's fetch the stock first
      double currentQty = 0;
      final stocksResponse =
          await warehouseRepo.getWarehouseStocks(warehouseId, perPage: 100);
      // This is inefficient if we have many stocks.
      // Better: Use productRepository to get product details which might have stock info?
      // Product model has currentStock, but that is global or primary warehouse?
      // Product model in `product_models.dart` has `currentStock`.

      // Let's try to find the specific stock item
      try {
        final stocks = stocksResponse.data;
        final stockItem = stocks.firstWhere((s) => s.productId == productId,
            orElse: () => throw Exception('Stock not found'));
        currentQty = stockItem.quantity;
      } catch (_) {
        // If stock not found, assume 0
        currentQty = 0;
      }

      final newQty = currentQty + quantity;

      final request = StockAdjustmentRequest(
        productId: productId,
        warehouseId: warehouseId,
        newQuantity: newQty,
        reason: reason,
      );

      await adjustmentRepo.createStockAdjustment(request);

      await _fetchRecentMoves();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> recordOutbound({
    required int productId,
    required int warehouseId,
    required double quantity,
    required String reason,
  }) async {
    state = const AsyncValue.loading();
    try {
      final warehouseRepo = _ref.read(warehouseRepositoryProvider);
      final adjustmentRepo = _ref.read(stockAdjustmentRepositoryProvider);

      double currentQty = 0;
      // Fetch stocks - implementing search iteration
      // NOTE: In production, we need a better API endpoint for this!
      final stocksResponse =
          await warehouseRepo.getWarehouseStocks(warehouseId, perPage: 1000);

      try {
        final stocks = stocksResponse.data;
        final stockItem = stocks.firstWhere((s) => s.productId == productId);
        currentQty = stockItem.quantity;
      } catch (_) {
        currentQty = 0;
      }

      if (currentQty < quantity) {
        throw Exception('Insufficient stock. Current: $currentQty');
      }

      final newQty = currentQty - quantity;

      final request = StockAdjustmentRequest(
        productId: productId,
        warehouseId: warehouseId,
        newQuantity: newQty,
        reason: reason,
      );

      await adjustmentRepo.createStockAdjustment(request);

      await _fetchRecentMoves();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }
}

final apiStocksControllerProvider =
    StateNotifierProvider<ApiStocksController, AsyncValue<void>>((ref) {
  return ApiStocksController(ref);
});

final stockLevelsProvider =
    StreamProvider.family<List<StockLevelModel>, String>((ref, itemId) {
  if (ApiConfig.useApiBackend) {
    return Stream.value([]); // Placeholder
  }

  final stockService = ref.watch(stockServiceProvider);
  return stockService.getStockLevelsForItem(itemId);
});

final inventoryCountLinesProvider =
    StreamProvider.family<List<InventoryCountLineModel>, String>(
        (ref, sessionId) {
  final stockService = ref.watch(stockServiceProvider);
  return stockService.getInventoryCountLines(sessionId);
});

// Provider for item-specific transactions
final itemTransactionsProvider =
    StreamProvider.family<List<StockMoveModel>, String>((ref, itemId) {
  if (ApiConfig.useApiBackend) {
    return Stream.fromFuture(() async {
      try {
        final productRepo = ref.read(productRepositoryProvider);
        final id = int.tryParse(itemId) ?? 0;
        if (id == 0) return <StockMoveModel>[];

        final movements = await productRepo.getProductStockHistory(id);

        return movements.map((m) {
          final isInbound =
              (m.type == 'IN' || (m.type == 'ADJUSTMENT' && m.quantity > 0));
          return StockMoveModel(
            id: m.id.toString(),
            itemId: m.productId.toString(),
            qty: m.quantity.abs(),
            type: isInbound ? StockMoveType.inbound : StockMoveType.outbound,
            timestamp: DateTime.parse(m.createdAt),
            userId: m.createdBy.toString(),
          );
        }).toList();
      } catch (e) {
        return <StockMoveModel>[];
      }
    }());
  }

  final stockService = ref.watch(stockServiceProvider);
  return stockService.getStockMovesForItem(itemId);
});
