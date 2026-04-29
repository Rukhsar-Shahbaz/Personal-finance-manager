import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/transaction_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
// DatabaseHelper — SQLite local cache for offline transaction storage
//
// Platform behaviour:
//   Android / iOS  → sqflite ka full SQLite database use hota hai
//   Web (Edge)     → sqflite supported nahi, isliye sab operations silently
//                    skip ho jaate hain (in-memory list Firestore se aata hai)
//
// Table: transactions
//   id        TEXT PRIMARY KEY
//   uid       TEXT NOT NULL       — Firebase user UID
//   title     TEXT NOT NULL
//   amount    REAL NOT NULL
//   type      TEXT NOT NULL       — 'income' | 'expense'
//   category  TEXT NOT NULL
//   date      INTEGER NOT NULL    — millisecondsSinceEpoch
//   note      TEXT
//   synced    INTEGER DEFAULT 0   — 0 = Firestore sync pending, 1 = synced
// ─────────────────────────────────────────────────────────────────────────────
class DatabaseHelper {
  // Singleton pattern — poori app mein ek hi instance hoga
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static const _dbName    = 'finwise.db';
  static const _dbVersion = 1;
  static const _table     = 'transactions';

  Database? _db;

  // ── Database open / create ───────────────────────────────────────────────

  // Database ka instance lo — agar pehle se open hai toh wahi return karo
  Future<Database?> get _database async {
    // Web par sqflite kaam nahi karta — null return karo
    if (kIsWeb) return null;
    _db ??= await _initDb();
    return _db;
  }

  Future<Database> _initDb() async {
    // Device par database file ka path banao
    final dbPath = await getDatabasesPath();
    final path   = join(dbPath, _dbName);
    debugPrint('📦 SQLite database path: $path');

    return openDatabase(
      path,
      version:   _dbVersion,
      onCreate:  _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // Pehli baar database create hone par table banao
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_table (
        id       TEXT    PRIMARY KEY,
        uid      TEXT    NOT NULL,
        title    TEXT    NOT NULL,
        amount   REAL    NOT NULL,
        type     TEXT    NOT NULL,
        category TEXT    NOT NULL,
        date     INTEGER NOT NULL,
        note     TEXT,
        synced   INTEGER NOT NULL DEFAULT 0
      )
    ''');
    debugPrint('✅ SQLite table "$_table" create ho gaya');
  }

  // Future schema migrations ke liye reserved
  Future<void> _onUpgrade(Database db, int old, int newV) async {}

  // ════════════════════════════════════════════════════════════════════════
  // INSERT
  // ════════════════════════════════════════════════════════════════════════

  // Ek transaction locally save karo
  // synced: false matlab abhi Firestore par push nahi hua
  Future<void> insertTransaction(
    String uid,
    TransactionModel tx, {
    bool synced = false,
  }) async {
    final db = await _database;
    if (db == null) {
      // Web par kuch nahi karna — Firestore directly use hota hai
      debugPrint('ℹ️ Web: SQLite skip — insertTransaction');
      return;
    }
    await db.insert(
      _table,
      _toRow(uid, tx, synced: synced),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    debugPrint('💾 Transaction save hua: ${tx.title}');
  }

  // Firestore se aaye saare transactions ek saath cache karo
  Future<void> insertAll(String uid, List<TransactionModel> txs) async {
    final db = await _database;
    if (db == null) {
      debugPrint('ℹ️ Web: SQLite skip — insertAll (${txs.length} items)');
      return;
    }
    final batch = db.batch();
    for (final tx in txs) {
      batch.insert(
        _table,
        _toRow(uid, tx, synced: true),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
    debugPrint('💾 ${txs.length} transactions SQLite mein cache ho gaye');
  }

  // ════════════════════════════════════════════════════════════════════════
  // READ
  // ════════════════════════════════════════════════════════════════════════

  // User ki saari transactions lo — newest pehle
  Future<List<TransactionModel>> getTransactions(String uid) async {
    final db = await _database;
    if (db == null) {
      // Web par empty list return karo — data Firestore se aayega
      debugPrint('ℹ️ Web: SQLite skip — getTransactions');
      return [];
    }
    final rows = await db.query(
      _table,
      where:    'uid = ?',
      whereArgs: [uid],
      orderBy:  'date DESC',
    );
    debugPrint('📖 SQLite se ${rows.length} transactions mili');
    return rows.map(_fromRow).toList();
  }

  // Woh transactions jo abhi Firestore par sync nahi hue
  Future<List<TransactionModel>> getPendingSync(String uid) async {
    final db = await _database;
    if (db == null) return [];
    final rows = await db.query(
      _table,
      where:    'uid = ? AND synced = 0',
      whereArgs: [uid],
    );
    debugPrint('🔄 ${rows.length} transactions sync pending hain');
    return rows.map(_fromRow).toList();
  }

  // ════════════════════════════════════════════════════════════════════════
  // UPDATE
  // ════════════════════════════════════════════════════════════════════════

  // Ek transaction ko synced mark karo
  Future<void> markSynced(String txId) async {
    final db = await _database;
    if (db == null) return;
    await db.update(
      _table,
      {'synced': 1},
      where:    'id = ?',
      whereArgs: [txId],
    );
  }

  // User ki saari pending transactions ko synced mark karo
  Future<void> markAllSynced(String uid) async {
    final db = await _database;
    if (db == null) return;
    await db.update(
      _table,
      {'synced': 1},
      where:    'uid = ? AND synced = 0',
      whereArgs: [uid],
    );
    debugPrint('✅ Saari transactions synced mark ho gayi');
  }

  // ════════════════════════════════════════════════════════════════════════
  // DELETE
  // ════════════════════════════════════════════════════════════════════════

  // Ek transaction delete karo by id
  Future<void> deleteTransaction(String txId) async {
    final db = await _database;
    if (db == null) return;
    await db.delete(_table, where: 'id = ?', whereArgs: [txId]);
    debugPrint('🗑️ Transaction delete ho gaya: $txId');
  }

  // Logout par user ki saari local transactions delete karo
  Future<void> clearUser(String uid) async {
    final db = await _database;
    if (db == null) return;
    final count = await db.delete(
      _table,
      where:    'uid = ?',
      whereArgs: [uid],
    );
    debugPrint('🧹 $count transactions clear ho gayi user: $uid');
  }

  // ════════════════════════════════════════════════════════════════════════
  // TEST FUNCTION — verify karne ke liye ke SQLite kaam kar raha hai
  // ════════════════════════════════════════════════════════════════════════

  // Ek test transaction save karo aur wapas read karo
  // Call karo: await DatabaseHelper.instance.saveTestTransaction('test_uid');
  Future<void> saveTestTransaction(String uid) async {
    if (kIsWeb) {
      debugPrint('ℹ️ Web par SQLite test skip — sqflite web support nahi karta');
      return;
    }

    // Test transaction banao
    final testTx = TransactionModel(
      id:       'test_${DateTime.now().millisecondsSinceEpoch}',
      title:    'SQLite Test Transaction',
      amount:   99.99,
      type:     TransactionType.expense,
      category: TransactionCategory.other,
      date:     DateTime.now(),
      note:     'Yeh test transaction hai',
    );

    // Save karo
    await insertTransaction(uid, testTx, synced: false);
    debugPrint('✅ Test transaction save ho gaya: ${testTx.id}');

    // Wapas read karo verify karne ke liye
    final all = await getTransactions(uid);
    debugPrint('📖 Total transactions in SQLite: ${all.length}');

    // Pending sync check karo
    final pending = await getPendingSync(uid);
    debugPrint('🔄 Pending sync count: ${pending.length}');
  }

  // ════════════════════════════════════════════════════════════════════════
  // SERIALISATION — TransactionModel ↔ SQLite row
  // ════════════════════════════════════════════════════════════════════════

  // TransactionModel ko database row mein convert karo
  Map<String, dynamic> _toRow(
    String uid,
    TransactionModel tx, {
    required bool synced,
  }) {
    return {
      'id':       tx.id,
      'uid':      uid,
      'title':    tx.title,
      'amount':   tx.amount,
      'type':     tx.type.name,
      'category': tx.category.name,
      'date':     tx.date.millisecondsSinceEpoch,
      'note':     tx.note,
      'synced':   synced ? 1 : 0,
    };
  }

  // Database row ko TransactionModel mein convert karo
  TransactionModel _fromRow(Map<String, dynamic> row) {
    return TransactionModel(
      id:       row['id']    as String,
      title:    row['title'] as String,
      amount:   (row['amount'] as num).toDouble(),
      type:     TransactionType.values
                  .firstWhere((e) => e.name == row['type']),
      category: TransactionCategory.values
                  .firstWhere((e) => e.name == row['category']),
      date:     DateTime.fromMillisecondsSinceEpoch(row['date'] as int),
      note:     row['note'] as String?,
    );
  }

  // ── Cleanup ──────────────────────────────────────────────────────────────

  // App band hone par database connection close karo
  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
      debugPrint('🔒 SQLite database close ho gaya');
    }
  }
}
