// lib/features/patient/Appointment/view/appointment3.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/features/patient/Appointment/data/booking_service.dart';
import 'package:vitala_app/features/patient/Appointment/data/booking_model.dart';

class AppointmentScreen3 extends StatefulWidget {
  const AppointmentScreen3({super.key});

  @override
  State<AppointmentScreen3> createState() => _AppointmentScreen3State();
}

class _AppointmentScreen3State extends State<AppointmentScreen3> {
  final BookingService _bookingService = BookingService();
  int selectedTab = 0; // 0=Upcoming, 1=Completed, 2=Canceled

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 16),
          _buildTabs(),
          const SizedBox(height: 16),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: () {
          if (GoRouter.of(context).canPop()) {
            GoRouter.of(context).pop();
          } else {
            GoRouter.of(context).go('/home');
          }
        },
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F4FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.west_rounded,
            color: Color(0xFF1E2A8C),
            size: 18,
          ),
        ),
      ),
      title: const Text(
        "My Appointment",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Color(0xFF1A1A2E),
        ),
      ),
    );
  }

  Widget _buildTabs() {
    final tabs = ["Upcoming", "Completed", "Canceled"];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(tabs.length, (index) {
        final isSelected = selectedTab == index;

        return GestureDetector(
          onTap: () => setState(() => selectedTab = index),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isSelected
                      ? const Color(0xFF1E2A8C)
                      : Colors.transparent,
                  width: 2.5,
                ),
              ),
            ),
            child: Text(
              tabs[index],
              style: TextStyle(
                fontSize: 14,
                fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.w400,
                color: isSelected
                    ? const Color(0xFF1E2A8C)
                    : const Color(0xFF888AAA),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildContent() {
    return StreamBuilder<List<BookingModel>>(
      stream: _bookingService.getUserBookings(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text("حدث خطأ: ${snapshot.error}"),
          );
        }

        final bookings = snapshot.data ?? [];

        List<BookingModel> filtered = [];

        if (selectedTab == 0) {
          filtered = bookings
              .where((b) => b.status == "Upcoming")
              .toList();
        } else if (selectedTab == 1) {
          filtered = bookings
              .where((b) => b.status == "Completed")
              .toList();
        } else if (selectedTab == 2) {
          filtered = bookings
              .where((b) => b.status == "Canceled")
              .toList();
        }

        if (filtered.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            return _buildAppointmentCard(filtered[index]);
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          const Text(
            "No appointments found",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            selectedTab == 0
                ? "You don't have any upcoming appointments"
                : "No appointments in this category",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentCard(BookingModel booking) {
    final bool isUpcoming = booking.status == "Upcoming";

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              booking.doctorImageUrl,
              width: 75,
              height: 75,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 75,
                height: 75,
                color: Colors.grey[300],
                child: const Icon(
                  Icons.person,
                  size: 35,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.doctorName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  booking.specialty,
                  style: const TextStyle(
                    color: Color(0xFF888AAA),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "${booking.date} | ${booking.time}",
                  style: const TextStyle(fontSize: 13.5),
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(booking.status)
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        booking.status,
                        style: TextStyle(
                          color: _getStatusColor(booking.status),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const Spacer(),

                    if (isUpcoming) ...[
                      TextButton(
                        onPressed: () async {
                          await _bookingService
                              .markAsCompleted(booking.id);

                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Appointment marked as completed",
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Completed",
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Cancel Appointment"),
                              content: const Text(
                                "Are you sure you want to cancel this appointment?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("No"),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, true),
                                  child: const Text(
                                    "Yes, Cancel",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          );

                          if (confirm == true) {
                            await _bookingService.cancelBooking(
                              booking.id,
                            );

                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text("Appointment canceled"),
                                ),
                              );
                            }
                          }
                        },
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    if (status == "Completed") {
      return const Color(0xFF2E7D32);
    }
    if (status == "Canceled") {
      return const Color(0xFFE53935);
    }
    return const Color(0xFF1E2A8C);
  }
}