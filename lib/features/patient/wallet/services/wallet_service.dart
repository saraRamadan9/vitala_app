import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/transaction_model.dart';

class WalletService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';

  // ── Real-time Balance ─────────────────────────────────────────────────────

  static Stream<double> get balanceStream {
    if (_uid.isEmpty) return Stream.value(0.0);
    return _firestore
        .collection('users')
        .doc(_uid)
        .snapshots()
        .map((doc) => (doc.data()?['walletBalance'] ?? 0.0).toDouble());
  }

  // ── Real-time Transactions ────────────────────────────────────────────────

  static Stream<List<TransactionModel>> get transactionsStream {
    if (_uid.isEmpty) return Stream.value([]);
    return _firestore
        .collection('users')
        .doc(_uid)
        .collection('transactions')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return TransactionModel(
          name: data['reason'] ?? 'Unknown',
          amount: (data['amount'] ?? 0.0).toDouble(),
          type: data['type'] == 'add'
              ? TransactionType.add
              : TransactionType.payment,
          date:
              (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
          category: data['category'],
        );
      }).toList();
    });
  }

  // ── One-off balance read ──────────────────────────────────────────────────

  static Future<double> getBalanceOnce() async {
    if (_uid.isEmpty) return 0.0;
    final doc =
        await _firestore.collection('users').doc(_uid).get();
    return (doc.data()?['walletBalance'] ?? 0.0).toDouble();
  }

  // ── Add Money ─────────────────────────────────────────────────────────────

  static Future<void> addMoney(double amount) async {
    if (_uid.isEmpty || amount <= 0) return;

    await _firestore.collection('users').doc(_uid).set(
      {'walletBalance': FieldValue.increment(amount)},
      SetOptions(merge: true),
    );

    await _addTransaction(
      type: 'add',
      amount: amount,
      reason: 'Wallet Top Up',
      category: 'Add Money',
    );
  }

  // ── Generic Pay (Send Money) ──────────────────────────────────────────────

  static Future<bool> pay({
    required String receiver,
    required double amount,
    required String category,
  }) async {
    if (_uid.isEmpty || amount <= 0) return false;

    final userRef = _firestore.collection('users').doc(_uid);

    final success = await _firestore.runTransaction<bool>((tx) async {
      final snapshot = await tx.get(userRef);
      final currentBalance =
          (snapshot.data()?['walletBalance'] ?? 0.0).toDouble();

      if (currentBalance < amount) return false;

      tx.set(
        userRef,
        {'walletBalance': FieldValue.increment(-amount)},
        SetOptions(merge: true),
      );

      return true;
    });

    if (success) {
      await _addTransaction(
        type: 'payment',
        amount: amount,
        reason: receiver,
        category: category,
      );
    }

    return success;
  }

  // ── Pay for Order / Booking (Pharmacy & Labs) ─────────────────────────────

  static Future<bool> payForOrder({
    required double amount,
    required String reason,
    required String category,
    String? referenceId,
  }) async {
    if (_uid.isEmpty || amount <= 0) return false;

    final userRef = _firestore.collection('users').doc(_uid);

    final success = await _firestore.runTransaction<bool>((tx) async {
      final snapshot = await tx.get(userRef);
      final currentBalance =
          (snapshot.data()?['walletBalance'] ?? 0.0).toDouble();

      if (currentBalance < amount) return false;

      tx.set(
        userRef,
        {'walletBalance': FieldValue.increment(-amount)},
        SetOptions(merge: true),
      );

      return true;
    });

    if (success) {
      await _addTransaction(
        type: 'payment',
        amount: amount,
        reason: reason,
        category: category,
        referenceId: referenceId,
      );
    }

    return success;
  }

  // ── Internal ──────────────────────────────────────────────────────────────

  static Future<void> _addTransaction({
    required String type,
    required double amount,
    required String reason,
    String? category,
    String? referenceId,
  }) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('transactions')
        .add({
      'type': type,
      'amount': amount,
      'reason': reason,
      'category': category,
      if (referenceId != null) 'referenceId': referenceId,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
