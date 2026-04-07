import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item_model.dart';

/// Service layer for all Firestore CRUD operations.
/// Widgets should call these methods instead of touching Firestore directly.
class InventoryService {
  final CollectionReference _col =
      FirebaseFirestore.instance.collection('inventory');

  // ── Create ──────────────────────────────────────────────────────────────

  /// Add a new inventory item to Firestore.
  Future<void> addItem(Item item) => _col.add(item.toMap());

  // ── Read ────────────────────────────────────────────────────────────────

  /// Real-time stream of all items, sorted newest-updated first.
  Stream<List<Item>> streamItems() {
    return _col
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) =>
                Item.fromMap(doc.id, doc.data() as Map<String, dynamic>))
            .toList());
  }

  // ── Update ──────────────────────────────────────────────────────────────

  /// Overwrite the fields of an existing item.
  Future<void> updateItem(Item item) =>
      _col.doc(item.id).update(item.toMap());

  // ── Delete ──────────────────────────────────────────────────────────────

  /// Permanently remove an item from the collection.
  Future<void> deleteItem(String id) => _col.doc(id).delete();
}
