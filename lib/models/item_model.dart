import 'package:cloud_firestore/cloud_firestore.dart';

/// Represents a single inventory item stored in Firestore.
class Item {
  final String id;
  final String name;
  final int quantity;
  final double price;
  final String category;
  final DateTime updatedAt;

  const Item({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    this.category = '',
    required this.updatedAt,
  });

  /// Build an Item from a Firestore document snapshot.
  factory Item.fromMap(String id, Map<String, dynamic> data) {
    return Item(
      id: id,
      name: data['name'] as String? ?? '',
      quantity: (data['quantity'] as num?)?.toInt() ?? 0,
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      category: data['category'] as String? ?? '',
      updatedAt:
          (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// Convert this item to a Map for writing to Firestore.
  Map<String, dynamic> toMap() => {
        'name': name,
        'quantity': quantity,
        'price': price,
        'category': category,
        'updatedAt': Timestamp.fromDate(updatedAt),
      };

  /// Total value of this item line (price × quantity).
  double get lineValue => price * quantity;

  /// True when quantity is at or below the low-stock threshold.
  bool get isLowStock => quantity <= 5;
}
