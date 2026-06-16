import 'package:flutter/material.dart';
import '../controller/rewards_controller.dart';
import '../model/reward_model.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  final RewardsController _ctrl = RewardsController();

  static const _primaryBlue = Color(0xFF1E2A8C);

  // Badge → icon mapping
  static const Map<String, IconData> _badgeIcons = {
    'Bronze'  : Icons.military_tech,
    'Silver'  : Icons.military_tech,
    'Gold'    : Icons.emoji_events,
    'Platinum': Icons.diamond,
  };

  static const Map<String, Color> _badgeColors = {
    'Bronze'  : Color(0xFFCD7F32),
    'Silver'  : Color(0xFF9E9E9E),
    'Gold'    : Color(0xFFFFB300),
    'Platinum': Color(0xFF7B1FA2),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Reward',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: StreamBuilder<RewardsModel>(
        stream: _ctrl.rewardsStream,
        builder: (context, snap) {
          final model = snap.data ?? RewardsModel.fromPoints(0);
          return ListView(
            padding: EdgeInsets.zero,
            children: [
              _buildBalanceCard(model),
              const SizedBox(height: 24),
              _buildPopularRewards(model),
              const SizedBox(height: 30),
            ],
          );
        },
      ),
    );
  }

  // ── Balance Card ──────────────────────────────────────────────────────────

  Widget _buildBalanceCard(RewardsModel model) {
    final badgeColor = _badgeColors[model.badge] ?? _primaryBlue;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 20),
        decoration: BoxDecoration(
          color: _primaryBlue,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: _primaryBlue.withOpacity(0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Badge chip
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'AVAILABLE BALANCE',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: badgeColor.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: badgeColor, width: 1.2),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _badgeIcons[model.badge] ?? Icons.military_tech,
                        color: badgeColor,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        model.badge,
                        style: TextStyle(
                          color: badgeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Points
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatNumber(model.points),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
                const SizedBox(width: 8),
                const Padding(
                  padding: EdgeInsets.only(bottom: 5),
                  child: Text(
                    'Points',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: model.progressToNextBadge,
                minHeight: 6,
                backgroundColor: Colors.white24,
                valueColor: AlwaysStoppedAnimation<Color>(badgeColor),
              ),
            ),

            const SizedBox(height: 8),

            // Progress label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  model.badge == 'Platinum'
                      ? 'You reached the highest tier! 🎉'
                      : '${_formatNumber(model.pointsToNext)} pts to ${model.nextBadge} Badge',
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '${(model.progressToNextBadge * 100).toInt()}%',
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Popular Rewards List ──────────────────────────────────────────────────

  Widget _buildPopularRewards(RewardsModel model) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Popular Rewards',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 12),
          ..._ctrl.popularRewards
              .map((item) => _buildRewardCard(item, model))
              .toList(),
        ],
      ),
    );
  }

  Widget _buildRewardCard(RewardItem item, RewardsModel model) {
    final canRedeem = model.points >= item.pointsCost;

    return GestureDetector(
      onTap: () => _onRedeemTap(item, canRedeem),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                item.imageUrl,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 64,
                  height: 64,
                  color: Colors.grey[100],
                  child: const Icon(Icons.card_giftcard,
                      color: Colors.grey, size: 28),
                ),
              ),
            ),
            const SizedBox(width: 14),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.stars_rounded,
                        size: 15,
                        color: canRedeem ? _primaryBlue : Colors.grey,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${_formatNumber(item.pointsCost)} Points',
                        style: TextStyle(
                          color: canRedeem ? _primaryBlue : Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow / lock
            Icon(
              canRedeem ? Icons.chevron_right_rounded : Icons.lock_outline,
              color: canRedeem ? Colors.grey : Colors.grey[300],
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  // ── Redeem dialog ─────────────────────────────────────────────────────────

  Future<void> _onRedeemTap(RewardItem item, bool canRedeem) async {
    if (!canRedeem) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'You need ${_formatNumber(item.pointsCost)} points to redeem this reward.'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Redeem Reward',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(
          'Redeem "${item.title}" for ${_formatNumber(item.pointsCost)} points?\n\n${item.description}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryBlue,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.pop(context, true),
            child:
                const Text('Confirm', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final success = await _ctrl.redeem(item);
    if (!mounted) return;

    final appliesAt = item.discountCategory == RewardCategory.lab
        ? 'lab'
        : 'pharmacy';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success
            ? (item.discountCategory != null
                ? '✅ "${item.title}" redeemed! It will be applied automatically at your next $appliesAt checkout.'
                : '✅ "${item.title}" redeemed successfully!')
            : '❌ Failed to redeem. Please try again.'),
        backgroundColor: success ? Colors.green : Colors.red[400],
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ── Util ──────────────────────────────────────────────────────────────────

  String _formatNumber(int n) {
    if (n >= 1000) {
      return '${(n / 1000).toStringAsFixed(n % 1000 == 0 ? 0 : 1)}k';
    }
    return n.toString();
  }
}
