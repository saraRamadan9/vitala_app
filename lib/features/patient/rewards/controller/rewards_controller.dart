import '../model/reward_model.dart';
import '../service/rewards_service.dart';

class RewardsController {
  Stream<RewardsModel> get rewardsStream => RewardsService.rewardsStream;

  /// Popular rewards catalogue shown in the UI.
  /// Items with a [discountCategory] are real checkout discounts — redeeming
  /// them creates a voucher that's applied automatically on the user's next
  /// matching pharmacy/lab payment. Items without one (Free Video Consult,
  /// Priority Appointment) are perks redeemed for points only.
  final List<RewardItem> popularRewards = const [
    RewardItem(
      title: '20% Pharmacy Discount',
      pointsCost: 500,
      imageUrl:
          'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=200&h=200&fit=crop',
      description: 'Get 20% off your next pharmacy order.',
      discountCategory: RewardCategory.pharmacy,
      discountPercent: 20,
    ),
    RewardItem(
      title: 'Free Video Consult',
      pointsCost: 1200,
      imageUrl:
          'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=200&h=200&fit=crop',
      description: 'Book a free 30-minute video consultation.',
    ),
    RewardItem(
      title: 'Free Lab Test',
      pointsCost: 800,
      imageUrl:
          'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=200&h=200&fit=crop',
      description: 'Redeem one free standard lab test.',
      discountCategory: RewardCategory.lab,
      discountPercent: 100,
    ),
    RewardItem(
      title: 'Priority Appointment',
      pointsCost: 600,
      imageUrl:
          'https://images.unsplash.com/photo-1585435557343-3b092031a831?w=200&h=200&fit=crop',
      description: 'Skip the queue for your next doctor visit.',
    ),
  ];

  Future<bool> redeem(RewardItem item) async {
    return RewardsService.redeem(item: item);
  }
}
