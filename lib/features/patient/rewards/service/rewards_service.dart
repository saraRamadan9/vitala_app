import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/reward_model.dart';

/// Points awarded per booking type
class RewardsConfig {
  static const int pharmacyPoints = 50;
  static const int labPoints      = 100;
  static const int doctorPoints   = 75;
}

class RewardsService {
  static final _db   = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static String get _uid => _auth.currentUser?.uid ?? '';

  // ── Real-time stream ──────────────────────────────────────────────────────

  static Stream<RewardsModel> get rewardsStream {
    if (_uid.isEmpty) return Stream.value(RewardsModel.fromPoints(0));
    return _db
        .collection('users')
        .doc(_uid)
        .snapshots()
        .map((doc) {
      final pts = (doc.data()?['rewardPoints'] ?? 0) as int;
      return RewardsModel.fromPoints(pts);
    });
  }

  // ── Add points ────────────────────────────────────────────────────────────

  /// Call this after every successful booking / order.
  /// [category] = pharmacy | lab | doctor
  /// [label]    = human-readable reason stored in history (e.g. "Lab Booking")
  static Future<void> addPoints({
    required RewardCategory category,
    required String label,
  }) async {
    if (_uid.isEmpty) return;

    final pts = _pointsFor(category);

    // Atomic increment on user doc
    await _db.collection('users').doc(_uid).set(
      {'rewardPoints': FieldValue.increment(pts)},
      SetOptions(merge: true),
    );

    // History sub-collection (optional but useful for the UI)
    await _db
        .collection('users')
        .doc(_uid)
        .collection('rewardHistory')
        .add({
      'points'    : pts,
      'label'     : label,
      'category'  : category.name,
      'timestamp' : FieldValue.serverTimestamp(),
    });
  }

  // ── Redeem reward ─────────────────────────────────────────────────────────

  /// Spends [item.pointsCost] points on [item]. If the reward is a checkout
  /// discount (i.e. it has a [RewardItem.discountCategory]), a matching
  /// [RewardVoucher] is created at the same time so it can be picked up and
  /// applied automatically the next time the user pays for that order type.
  static Future<bool> redeem({required RewardItem item}) async {
    if (_uid.isEmpty) return false;

    final userRef    = _db.collection('users').doc(_uid);
    final historyRef = userRef.collection('rewardHistory').doc();
    final voucherRef =
        item.discountCategory != null ? userRef.collection('vouchers').doc() : null;

    return _db.runTransaction<bool>((txn) async {
      final snap    = await txn.get(userRef);
      final current = (snap.data()?['rewardPoints'] ?? 0) as int;
      if (current < item.pointsCost) return false;

      txn.update(userRef, {'rewardPoints': FieldValue.increment(-item.pointsCost)});

      txn.set(historyRef, {
        'points'    : -item.pointsCost,
        'label'     : 'Redeemed: ${item.title}',
        'category'  : 'redeem',
        'timestamp' : FieldValue.serverTimestamp(),
      });

      if (voucherRef != null) {
        txn.set(voucherRef, {
          'rewardTitle'     : item.title,
          'category'        : item.discountCategory!.name,
          'discountPercent' : item.discountPercent ?? 0,
          'used'            : false,
          'redeemedAt'      : FieldValue.serverTimestamp(),
        });
      }

      return true;
    });
  }

  // ── Checkout vouchers ───────────────────────────────────────────────────

  /// Returns the user's oldest unused discount voucher for [category],
  /// or null if they don't have one. Used by the payment screen so points
  /// redeemed for "20% Pharmacy Discount" / "Free Lab Test" etc. actually
  /// reduce the amount charged at checkout.
  static Future<RewardVoucher?> getActiveVoucher(RewardCategory category) async {
    if (_uid.isEmpty) return null;

    final snap = await _db
        .collection('users')
        .doc(_uid)
        .collection('vouchers')
        .where('category', isEqualTo: category.name)
        .where('used', isEqualTo: false)
        .limit(1)
        .get();

    if (snap.docs.isEmpty) return null;
    return _voucherFromDoc(snap.docs.first);
  }

  /// Marks a voucher as spent. Call this right after a payment that applied
  /// the discount succeeds — never before, so a failed/cancelled payment
  /// doesn't burn the user's voucher for nothing.
  static Future<void> markVoucherUsed(String voucherId) async {
    if (_uid.isEmpty) return;
    await _db
        .collection('users')
        .doc(_uid)
        .collection('vouchers')
        .doc(voucherId)
        .update({'used': true});
  }

  static RewardVoucher _voucherFromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    return RewardVoucher(
      id: doc.id,
      rewardTitle: data['rewardTitle'] ?? '',
      category: RewardCategory.values.firstWhere(
        (c) => c.name == data['category'],
        orElse: () => RewardCategory.pharmacy,
      ),
      discountPercent: (data['discountPercent'] ?? 0).toDouble(),
      used: data['used'] ?? false,
    );
  }

  // ── Helper ────────────────────────────────────────────────────────────────

  static int _pointsFor(RewardCategory cat) {
    switch (cat) {
      case RewardCategory.pharmacy: return RewardsConfig.pharmacyPoints;
      case RewardCategory.lab:      return RewardsConfig.labPoints;
      case RewardCategory.doctor:   return RewardsConfig.doctorPoints;
    }
  }
}
