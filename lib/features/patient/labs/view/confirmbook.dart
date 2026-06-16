import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/labs/view/mybookingpage.dart';
import 'package:vitala_app/features/patient/rewards/service/rewards_service.dart';
import 'package:vitala_app/features/patient/rewards/model/reward_model.dart';

class SuccessPage extends StatefulWidget {
  final String bookingId;
  final String date;
  final String time;
  final String address;
  final String labName;

  const SuccessPage({
    super.key,
    required this.bookingId,
    required this.date,
    required this.time,
    required this.address,
    this.labName = 'Lab',
  });

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  int _earnedPoints = 0;
  bool _pointsAdded = false;

  @override
  void initState() {
    super.initState();
    _addPoints();
  }

  Future<void> _addPoints() async {
    await RewardsService.addPoints(
      category: RewardCategory.lab,
      label: 'Lab Booking — ${widget.bookingId}',
    );
    if (!mounted) return;
    setState(() {
      _earnedPoints = RewardsConfig.labPoints;
      _pointsAdded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF4CAF50),
                child: Icon(Icons.check, color: Colors.white, size: 60),
              ),
              const SizedBox(height: 30),
              const Text(
                "Booking Confirmed!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your appointment has been booked successfully.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),

              // ── Points earned banner ──────────────────────────────────
              if (_pointsAdded) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2A8C).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                        color: const Color(0xFF1E2A8C).withOpacity(0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.stars_rounded,
                          color: Color(0xFF1E2A8C), size: 20),
                      const SizedBox(width: 6),
                      Text(
                        '+$_earnedPoints Points earned!',
                        style: const TextStyle(
                          color: Color(0xFF1E2A8C),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 40),

              _buildDetailRow("BOOKING ID", widget.bookingId),
              const Divider(height: 30, color: Colors.black12),
              _buildDetailRow("LAB", widget.labName),
              const Divider(height: 30, color: Colors.black12),
              _buildDetailRow(
                  "DATE & TIME", "${widget.date}, ${widget.time}"),
              const Divider(height: 30, color: Colors.black12),
              _buildDetailRow("LOCATION", widget.address),

              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyBookingsPage(
                          bookingId: widget.bookingId,
                          date: widget.date,
                          time: widget.time,
                          address: widget.address,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "View My Bookings",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                color: Colors.black45,
                letterSpacing: 1.2)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A))),
      ],
    );
  }
}
