import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/labs/view/mybookingpage.dart';

class SuccessPage extends StatelessWidget {
  final String bookingId;
  final String date;
  final String time;
  final String address;

  const SuccessPage({
    super.key,
    required this.bookingId,
    required this.date,
    required this.time,
    required this.address,
  });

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
              const Text("Booking Confirmed!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text("Your appointment has been booked successfully.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54)),

              const SizedBox(height: 40),

              _buildDetailRow("BOOKING ID", bookingId),
              const Divider(height: 30, color: Colors.black12),
              _buildDetailRow("DATE & TIME", "$date, $time"),
              const Divider(height: 30, color: Colors.black12),
              _buildDetailRow("LOCATION", address),

              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyBookingsPage(
                          bookingId: bookingId,
                          date: date,
                          time: time,
                          address: address,
                        ),
                      ),
                    );
                  },
                  child: const Text("View My Bookings",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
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
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black45, letterSpacing: 1.2)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E3A8A))),
      ],
    );
  }
}