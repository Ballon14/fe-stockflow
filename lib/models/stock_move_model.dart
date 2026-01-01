import 'package:cloud_firestore/cloud_firestore.dart';

enum StockMoveType { inbound, outbound, transfer, adjustment }

class StockMoveModel {
  final String id;
  final String itemId;
  final String userId;
  final double qty;
  final StockMoveType type;
  final DateTime timestamp;
  final String? locationId;
  final String? notes;

  StockMoveModel({
    required this.id,
    required this.itemId,
    required this.userId,
    required this.qty,
    required this.type,
    required this.timestamp,
    this.locationId,
    this.notes,
  });

  factory StockMoveModel.fromFirestore(Map<String, dynamic> data, String id) {
    return StockMoveModel(
      id: id,
      itemId: data['itemId'] ?? '',
      userId: data['userId'] ?? '',
      qty: (data['qty'] ?? 0).toDouble(),
      type: _parseType(data['type']),
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      locationId: data['locationId'],
      notes: data['notes'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'itemId': itemId,
      'userId': userId,
      'qty': qty,
      'type': type
          .name, // Use enum name for cleaner storage (inbound, outbound, etc.)
      'timestamp': Timestamp.fromDate(timestamp),
      'locationId': locationId,
      'notes': notes,
    };
  }

  static StockMoveType _parseType(String? type) {
    switch (type) {
      case 'inbound':
        return StockMoveType.inbound;
      case 'outbound':
        return StockMoveType.outbound;
      case 'transfer':
        return StockMoveType.transfer;
      case 'adjustment':
        return StockMoveType.adjustment;
      default:
        return StockMoveType.inbound;
    }
  }
}
