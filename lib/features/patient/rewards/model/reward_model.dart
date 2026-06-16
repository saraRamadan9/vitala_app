enum RewardCategory { pharmacy, lab, doctor }

class RewardItem {
  final String title;
  final int pointsCost;
  final String imageUrl;
  final String description;

  /// If this reward grants a checkout discount (rather than just a perk),
  /// these two fields say which order type it applies to and how much
  /// it knocks off. Null for non-monetary perks like "Priority Appointment".
  final RewardCategory? discountCategory;
  final double? discountPercent;

  const RewardItem({
    required this.title,
    required this.pointsCost,
    required this.imageUrl,
    required this.description,
    this.discountCategory,
    this.discountPercent,
  });
}

/// A redeemed discount sitting in the user's account, ready to be applied
/// to their next matching order at checkout.
class RewardVoucher {
  final String id;
  final String rewardTitle;
  final RewardCategory category;
  final double discountPercent;
  final bool used;

  const RewardVoucher({
    required this.id,
    required this.rewardTitle,
    required this.category,
    required this.discountPercent,
    required this.used,
  });
}

class RewardsModel {
  final int points;
  final String badge;
  final double progressToNextBadge; // 0.0 → 1.0
  final String nextBadge;

  const RewardsModel({
    required this.points,
    required this.badge,
    required this.progressToNextBadge,
    required this.nextBadge,
  });

  /// Points thresholds
  static const int silverThreshold = 500;
  static const int goldThreshold   = 1500;
  static const int platinumThreshold = 3000;

  factory RewardsModel.fromPoints(int points) {
    if (points >= platinumThreshold) {
      return RewardsModel(
        points: points,
        badge: 'Platinum',
        progressToNextBadge: 1.0,
        nextBadge: 'Platinum',
      );
    } else if (points >= goldThreshold) {
      final progress =
          (points - goldThreshold) / (platinumThreshold - goldThreshold);
      return RewardsModel(
        points: points,
        badge: 'Gold',
        progressToNextBadge: progress.clamp(0.0, 1.0),
        nextBadge: 'Platinum',
      );
    } else if (points >= silverThreshold) {
      final progress =
          (points - silverThreshold) / (goldThreshold - silverThreshold);
      return RewardsModel(
        points: points,
        badge: 'Silver',
        progressToNextBadge: progress.clamp(0.0, 1.0),
        nextBadge: 'Gold',
      );
    } else {
      return RewardsModel(
        points: points,
        badge: 'Bronze',
        progressToNextBadge: (points / silverThreshold).clamp(0.0, 1.0),
        nextBadge: 'Silver',
      );
    }
  }

  /// Points needed to reach next badge
  int get pointsToNext {
    if (badge == 'Bronze')   return silverThreshold - points;
    if (badge == 'Silver')   return goldThreshold - points;
    if (badge == 'Gold')     return platinumThreshold - points;
    return 0;
  }
}
