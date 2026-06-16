import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class BookingPage extends StatefulWidget {
  // Price of the selected test, forwarded from TestDetailsPage so it can
  // reach the payment step at the end of the booking flow.
  final String price;

  const BookingPage({super.key, this.price = "0 EGP"});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime selectedDate = DateTime.now();
  DateTime focusedMonth = DateTime.now();
  String selectedTime = "11:00 AM";

  final List<String> times = [
    "09:00 AM", "11:00 AM", "01:00 PM", "04:00 PM", "06:00 PM", "08:00 PM"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Book Appointment", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              _buildStepper(),
              const SizedBox(height: 30),

              const Text("Select Date", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              _buildCalendarHeader(),
              _buildCalendarGrid(),

              const SizedBox(height: 30),
              const Text("Select Time", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: times.map((time) => _buildTimeItem(time)).toList(),
                ),
              ),

              const SizedBox(height: 50),
              _buildNextButton(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(DateFormat('MMMM yyyy').format(focusedMonth), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Row(
          children: [
            IconButton(icon: const Icon(Icons.chevron_left), onPressed: () {
              setState(() => focusedMonth = DateTime(focusedMonth.year, focusedMonth.month - 1));
            }),
            IconButton(icon: const Icon(Icons.chevron_right), onPressed: () {
              setState(() => focusedMonth = DateTime(focusedMonth.year, focusedMonth.month + 1));
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildCalendarGrid() {
    final daysInMonth = DateUtils.getDaysInMonth(focusedMonth.year, focusedMonth.month);
    final firstWeekday = DateTime(focusedMonth.year, focusedMonth.month, 1).weekday % 7;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"].map((d) => Expanded(child: Center(child: Text(d, style: const TextStyle(color: Colors.grey, fontSize: 12))))).toList(),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 8, crossAxisSpacing: 8),
          itemCount: daysInMonth + firstWeekday,
          itemBuilder: (context, index) {
            if (index < firstWeekday) return const SizedBox();
            final day = index - firstWeekday + 1;
            final currentDate = DateTime(focusedMonth.year, focusedMonth.month, day);
            final isSelected = selectedDate.year == currentDate.year && selectedDate.month == currentDate.month && selectedDate.day == currentDate.day;
            final isToday = DateUtils.isSameDay(currentDate, DateTime.now());

            return GestureDetector(
              onTap: () => setState(() => selectedDate = currentDate),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF1E3A8A) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: isToday && !isSelected ? Border.all(color: const Color(0xFF1E3A8A), width: 1.5) : null,
                ),
                child: Text("$day", style: TextStyle(color: isSelected ? Colors.white : isToday ? const Color(0xFF1E3A8A) : Colors.black, fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal)),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTimeItem(String time) {
    bool isSelected = selectedTime == time;
    return GestureDetector(
      onTap: () => setState(() => selectedTime = time),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E3A8A) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
        ),
        child: Text(time, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildStepper() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("1 Test", style: TextStyle(color: Colors.grey, fontSize: 13)),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
          decoration: BoxDecoration(color: const Color(0xFF1E3A8A), borderRadius: BorderRadius.circular(20)),
          child: const Text("2 Appointment", style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        const Text("3 Confirm", style: TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }

  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E3A8A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: () {
          context.push(
            AppRoutes.address,
            extra: {
              'selectedDate': selectedDate,
              'selectedTime': selectedTime,
              'price': widget.price,
            },
          );
        },
        child: const Text("Next", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}