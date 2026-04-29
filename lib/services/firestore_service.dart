import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/transaction_model.dart';

/// All Firestore CRUD operations.
/// Collections:
///   users/{uid}                    — user profile
///   users/{uid}/transactions/{id}  — user's transactions
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Collection refs ──────────────────────────────────────────────────────
  CollectionReference<Map<String, dynamic>> _usersCol() =>
      _db.collection('users');

  CollectionReference<Map<String, dynamic>> _txCol(String uid) =>
      _db.collection('users').doc(uid).collection('transactions');

  // ════════════════════════════════════════════════════════════════════════
  // USER
  // ════════════════════════════════════════════════════════════════════════

  /// Create or overwrite user document.
  Future<void> createUser(UserModel user) async {
    await _usersCol().doc(user.uid).set(user.toMap());
  }

  /// Fetch user document. Returns null if not found.
  Future<UserModel?> getUser(String uid) async {
    final doc = await _usersCol().doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserModel.fromMap(doc.data()!);
  }

  /// Update specific fields on the user document.
  Future<void> updateUser(String uid, Map<String, dynamic> fields) async {
    await _usersCol().doc(uid).update(fields);
  }

  // ════════════════════════════════════════════════════════════════════════
  // TRANSACTIONS
  // ════════════════════════════════════════════════════════════════════════

  /// Add a new transaction for [uid].
  Future<void> addTransaction(String uid, TransactionModel tx) async {
    await _txCol(uid).doc(tx.id).set(_txToMap(tx));
  }

  /// Delete a transaction by [txId] for [uid].
  Future<void> deleteTransaction(String uid, String txId) async {
    await _txCol(uid).doc(txId).delete();
  }

  /// Fetch all transactions for [uid], ordered by date descending.
  Future<List<TransactionModel>> getTransactions(String uid) async {
    final snap = await _txCol(uid)
        .orderBy('date', descending: true)
        .get();
    return snap.docs.map((d) => _txFromMap(d.data())).toList();
  }

  /// Real-time stream of transactions for [uid].
  Stream<List<TransactionModel>> transactionsStream(String uid) {
    return _txCol(uid)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => _txFromMap(d.data())).toList());
  }

  // ── Serialisation helpers ────────────────────────────────────────────────
  Map<String, dynamic> _txToMap(TransactionModel tx) => {
        'id': tx.id,
        'title': tx.title,
        'amount': tx.amount,
        'type': tx.type.name,
        'category': tx.category.name,
        'date': tx.date.millisecondsSinceEpoch,
        'note': tx.note,
      };

  TransactionModel _txFromMap(Map<String, dynamic> m) => TransactionModel(
        id: m['id'] as String,
        title: m['title'] as String,
        amount: (m['amount'] as num).toDouble(),
        type: TransactionType.values.firstWhere((e) => e.name == m['type']),
        category: TransactionCategory.values
            .firstWhere((e) => e.name == m['category']),
        date: DateTime.fromMillisecondsSinceEpoch(m['date'] as int),
        note: m['note'] as String?,
      );
}
