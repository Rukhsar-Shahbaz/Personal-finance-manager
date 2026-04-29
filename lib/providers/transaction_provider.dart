import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../services/firestore_service.dart';
import '../services/database_helper.dart';

class TransactionProvider extends ChangeNotifier {
  final FirestoreService _remote = FirestoreService();
  final DatabaseHelper _local = DatabaseHelper.instance;

  final List<TransactionModel> _transactions = [];
  bool _firestoreMode = false;
  String? _currentUid;

  // ── Seed data shown when no user is logged in ────────────────────────────
  static final List<TransactionModel> _seed = [
    TransactionModel(id: 's1', title: 'Monthly Salary', amount: 4000.00, type: TransactionType.income, category: TransactionCategory.salary, date: DateTime(2026, 4, 30), note: 'April salary'),
    TransactionModel(id: 's2', title: 'Groceries', amount: 120.50, type: TransactionType.expense, category: TransactionCategory.food, date: DateTime(2026, 4, 28)),
    TransactionModel(id: 's3', title: 'Netflix', amount: 15.99, type: TransactionType.expense, category: TransactionCategory.entertainment, date: DateTime(2026, 4, 27)),
    TransactionModel(id: 's4', title: 'Freelance Project', amount: 850.00, type: TransactionType.income, category: TransactionCategory.other, date: DateTime(2026, 4, 25), note: 'Web design project'),
    TransactionModel(id: 's5', title: 'Electricity Bill', amount: 75.00, type: TransactionType.expense, category: TransactionCategory.utilities, date: DateTime(2026, 4, 24)),
    TransactionModel(id: 's6', title: 'Uber Ride', amount: 22.00, type: TransactionType.expense, category: TransactionCategory.transport, date: DateTime(2026, 4, 23)),
    TransactionModel(id: 's7', title: 'Gym Membership', amount: 45.00, type: TransactionType.expense, category: TransactionCategory.health, date: DateTime(2026, 4, 22)),
    TransactionModel(id: 's8', title: 'Online Shopping', amount: 199.99, type: TransactionType.expense, category: TransactionCategory.shopping, date: DateTime(2026, 4, 20)),
    TransactionModel(id: 's9', title: 'Bonus', amount: 500.00, type: TransactionType.income, category: TransactionCategory.salary, date: DateTime(2026, 4, 18)),
    TransactionModel(id: 's10', title: 'Restaurant', amount: 55.00, type: TransactionType.expense, category: TransactionCategory.food, date: DateTime(2026, 4, 17)),
  ];

  TransactionProvider() {
    _transactions.addAll(_seed);
  }

  // ════════════════════════════════════════════════════════════════════════
  // AUTH LIFECYCLE
  // ════════════════════════════════════════════════════════════════════════

  /// Called by _AppRoot when a user logs in.
  /// Strategy:
  ///   1. Load from SQLite immediately (instant UI).
  ///   2. Fetch from Firestore in background.
  ///   3. Cache Firestore results back to SQLite.
  ///   4. Push any pending local writes to Firestore.
  Future<void> loadFromFirestore(String uid) async {
    _firestoreMode = true;
    _currentUid = uid;

    // 1 — Show local cache instantly
    final cached = await _local.getTransactions(uid);
    if (cached.isNotEmpty) {
      _transactions
        ..clear()
        ..addAll(cached);
      notifyListeners();
    }

    // 2 — Fetch fresh from Firestore
    try {
      final remote = await _remote.getTransactions(uid);

      // 3 — Cache to SQLite
      await _local.insertAll(uid, remote);

      _transactions
        ..clear()
        ..addAll(remote);
      notifyListeners();

      // 4 — Push any pending local writes
      await _syncPending(uid);
    } catch (_) {
      // Offline — keep showing cached data, no crash
    }
  }

  /// Push transactions that were saved offline to Firestore.
  Future<void> _syncPending(String uid) async {
    final pending = await _local.getPendingSync(uid);
    for (final tx in pending) {
      try {
        await _remote.addTransaction(uid, tx);
        await _local.markSynced(tx.id);
      } catch (_) {
        // Will retry next time
      }
    }
  }

  /// Called on logout — clear data and reset to seed.
  Future<void> resetToSeed() async {
    if (_currentUid != null) {
      await _local.clearUser(_currentUid!);
    }
    _firestoreMode = false;
    _currentUid = null;
    _transactions
      ..clear()
      ..addAll(_seed);
    notifyListeners();
  }

  // ════════════════════════════════════════════════════════════════════════
  // GETTERS
  // ════════════════════════════════════════════════════════════════════════

  List<TransactionModel> get transactions {
    final list = List<TransactionModel>.from(_transactions);
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  double get totalIncome =>
      _transactions.where((t) => t.isIncome).fold(0, (s, t) => s + t.amount);
  double get totalExpense =>
      _transactions.where((t) => !t.isIncome).fold(0, (s, t) => s + t.amount);
  double get totalBalance => totalIncome - totalExpense;

  List<TransactionModel> getByType(TransactionType type) {
    final list = _transactions.where((t) => t.type == type).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  Map<TransactionCategory, double> getCategoryTotals(TransactionType type) {
    final map = <TransactionCategory, double>{};
    for (final t in _transactions.where((t) => t.type == type)) {
      map[t.category] = (map[t.category] ?? 0) + t.amount;
    }
    return map;
  }

  // ════════════════════════════════════════════════════════════════════════
  // MUTATIONS
  // ════════════════════════════════════════════════════════════════════════

  Future<void> addTransaction(TransactionModel tx) async {
    _transactions.add(tx);
    notifyListeners();

    if (_firestoreMode && _currentUid != null) {
      // Save to SQLite as synced=false first (offline safety)
      await _local.insertTransaction(_currentUid!, tx, synced: false);
      try {
        await _remote.addTransaction(_currentUid!, tx);
        await _local.markSynced(tx.id);
      } catch (_) {
        // Stays as pending — will sync next login
      }
    }
  }

  Future<void> deleteTransaction(String id) async {
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();

    await _local.deleteTransaction(id);

    if (_firestoreMode && _currentUid != null) {
      try {
        await _remote.deleteTransaction(_currentUid!, id);
      } catch (_) {
        // Ignore offline delete — Firestore will be stale until next sync
      }
    }
  }
}
