import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/Appointment/view/appointment3.dart';
import 'package:vitala_app/features/patient/Appointment/view/wating_list.dart';

class AppointmentScreen2 extends StatefulWidget {
  final String doctorName;
  final String specialty;
  final String initials;
  final Color avatarColor;

  const AppointmentScreen2({
    super.key,
    required this.doctorName,
    required this.specialty,
    required this.initials,
    required this.avatarColor,
  });

  @override
  State<AppointmentScreen2> createState() => _AppointmentScreen2State();
}

class _AppointmentScreen2State extends State<AppointmentScreen2> {
  int selectedDayIndex = 2;
  String selectedTime = "07:40 PM";
  int currentMonthOffset = 0;

  final List<String> months = [
    "January", "February", "March", "April",
    "May", "June", "July", "August",
    "September", "October", "November", "December"
  ];

  int get currentMonthIndex => (7 + currentMonthOffset) % 12;
  String get currentMonth => months[currentMonthIndex];

  final List<Map<String, String>> days = [
    {"day": "Sun", "date": "01"},
    {"day": "Mon", "date": "02"},
    {"day": "Tue", "date": "03"},
    {"day": "Wed", "date": "04"},
    {"day": "Thu", "date": "05"},
    {"day": "Fri", "date": "06"},
    {"day": "Sat", "date": "07"},
  ];

  final Set<int> fullyBookedDays = {1, 4}; // Mon=1, Thu=4 محجوزين

  final Map<int, Set<String>> bookedSlotsByDay = {
    2: {
      "10:10 AM", "10:30 AM", "10:50 AM", "11:20 AM", "11:40 AM",
      "02:00 PM", "07:00 PM", "07:20 PM", "07:40 PM", "08:00 PM", "08:20 PM"}, // Tue عنده بعض محجوز
    5: {"10:10 AM", "10:50 AM", "11:20 AM", "02:00 PM", "07:20 PM"}, // Fri
  };

  final List<String> morningSlots = [
    "10:10 AM", "10:30 AM", "10:50 AM", "11:20 AM", "11:40 AM",
  ];

  final List<String> eveningSlots = [
    "02:00 PM", "07:00 PM", "07:20 PM",
    "07:40 PM", "08:00 PM", "08:20 PM",
  ];

  //  helpers
  bool _isDayFullyBooked(int dayIndex) =>
      fullyBookedDays.contains(dayIndex);

  bool _isSlotBooked(String time) =>
      bookedSlotsByDay[selectedDayIndex]?.contains(time) ?? false;

  bool get _allSlotsBooked {
    final allSlots = [...morningSlots, ...eveningSlots];
    final booked = bookedSlotsByDay[selectedDayIndex] ?? {};
    return booked.containsAll(allSlots);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          _buildDoctorCard(),
          const SizedBox(height: 24),
          _buildMonthSelector(),
          const SizedBox(height: 16),
          _buildDaysRow(),
          const SizedBox(height: 28),
          _buildSlotsSection("Morning Slots", morningSlots),
          const SizedBox(height: 24),
          _buildSlotsSection("Evening Slots", eveningSlots),
          const SizedBox(height: 32),
          _buildActionButton(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  //  APP BAR
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F4FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF1E2A8C), size: 18),
        ),
      ),
      title: const Text(
        "Appointment",
        style: TextStyle(
          color: Color(0xFF1A1A2E),
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  //  DOCTOR CARD
  Widget _buildDoctorCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: widget.avatarColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                widget.initials,
                style: TextStyle(
                  color: widget.avatarColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.doctorName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF1A1A2E),
                    )),
                const SizedBox(height: 4),
                Text(widget.specialty,
                    style: const TextStyle(
                        color: Color(0xFF888AAA), fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.star, color: Color(0xFFFFB300), size: 14),
                    Icon(Icons.star, color: Color(0xFFFFB300), size: 14),
                    Icon(Icons.star, color: Color(0xFFFFB300), size: 14),
                    Icon(Icons.star, color: Color(0xFFFFB300), size: 14),
                    Icon(Icons.star_half, color: Color(0xFFFFB300), size: 14),
                    SizedBox(width: 4),
                    Text("4.5",
                        style: TextStyle(
                            fontSize: 12, color: Color(0xFF888AAA))),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2A8C).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Available",
                style: TextStyle(
                    color: Color(0xFF1E2A8C),
                    fontSize: 11,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  //  MONTH SELECTOR
  Widget _buildMonthSelector() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => setState(() => currentMonthOffset--),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.chevron_left,
                color: Color(0xFF1E2A8C), size: 20),
          ),
        ),
        const SizedBox(width: 10),
        Text(currentMonth,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            )),
        const SizedBox(width: 6),
        const Icon(Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF888AAA), size: 20),
        const Spacer(),
        GestureDetector(
          onTap: () => setState(() => currentMonthOffset++),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.chevron_right,
                color: Color(0xFF1E2A8C), size: 20),
          ),
        ),
      ],
    );
  }

  //  DAYS ROW
  Widget _buildDaysRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(days.length, (index) {
          final item = days[index];
          final bool isSelected = selectedDayIndex == index;
          final bool isFullyBooked = _isDayFullyBooked(index);

          return GestureDetector(
            // لو اليوم محجوز بالكامل مينفعش يُختار
            onTap: isFullyBooked
                ? null
                : () => setState(() {
              selectedDayIndex = index;
              selectedTime = ""; // reset الوقت لما تغير اليوم
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 40,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isFullyBooked
                    ? Colors.grey.shade200          // محجوز = رمادي
                    : isSelected
                    ? const Color(0xFF1E2A8C)   // مختار = أزرق
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    item["day"]!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isFullyBooked
                          ? Colors.grey.shade400
                          : isSelected
                          ? Colors.white.withValues(alpha: 0.8)
                          : const Color(0xFF888AAA),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item["date"]!,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isFullyBooked
                          ? Colors.grey.shade400
                          : isSelected
                          ? Colors.white
                          : const Color(0xFF1A1A2E),
                    ),
                  ),
                  // نقطة صغيرة تدل إنه محجوز
                  if (isFullyBooked) ...[
                    const SizedBox(height: 4),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.red.shade300,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  //  SLOTS SECTION
  Widget _buildSlotsSection(String title, List<String> slots) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            )),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: slots.map((time) => _buildTimeSlot(time)).toList(),
        ),
      ],
    );
  }

  Widget _buildTimeSlot(String time) {
    final bool isSelected = selectedTime == time;
    final bool isBooked = _isSlotBooked(time);

    return GestureDetector(
      // لو محجوز مينفعش يُختار
      onTap: isBooked ? null : () => setState(() => selectedTime = time),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isBooked
              ? Colors.grey.shade100                // محجوز = رمادي فاتح
              : isSelected
              ? const Color(0xFF1E2A8C)         // مختار = أزرق
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isBooked
                ? Colors.grey.shade300
                : isSelected
                ? const Color(0xFF1E2A8C)
                : Colors.grey.shade200,
          ),
          boxShadow: isSelected && !isBooked
              ? [
            BoxShadow(
              color: const Color(0xFF1E2A8C).withValues(alpha: 0.25),
              blurRadius: 8,
              offset: const Offset(0, 3),
            )
          ]
              : [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              time,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isBooked
                    ? Colors.grey.shade400          // محجوز = نص رمادي
                    : isSelected
                    ? Colors.white
                    : const Color(0xFF444466),
                decoration: isBooked
                    ? TextDecoration.lineThrough    // خط على المحجوز
                    : TextDecoration.none,
              ),
            ),
            if (isBooked) ...[
              const SizedBox(width: 4),
              Icon(Icons.lock_outline_rounded,
                  size: 11, color: Colors.grey.shade400),
            ],
          ],
        ),
      ),
    );
  }

  //  ACTION BUTTON (Confirm أو Waiting List)
  Widget _buildActionButton() {
    // لو كل الـ slots محجوزة → Waiting List
    if (_allSlotsBooked) {
      return SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => WaitingListScreen(
                  doctorName: widget.doctorName,
                  specialty: widget.specialty,
                ),
              ),
            );
          },
          icon: const Icon(Icons.access_time_rounded,
              color: Colors.white, size: 20),
          label: const Text(
            "Join Waiting List",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE53935),
            elevation: 4,
            shadowColor: const Color(0xFFE53935).withValues(alpha: 0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      );
    }

    final bool canConfirm = selectedTime.isNotEmpty;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: canConfirm
            ? () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AppointmentScreen3(),
            ),
          );
        }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E2A8C),
          disabledBackgroundColor: Colors.grey.shade300,
          elevation: canConfirm ? 4 : 0,
          shadowColor: const Color(0xFF1E2A8C).withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          "Confirm Appointment",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}



