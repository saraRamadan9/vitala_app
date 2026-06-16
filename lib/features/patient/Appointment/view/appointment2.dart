import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vitala_app/features/patient/Appointment/controller/apointment_viewmodel.dart';
import 'package:vitala_app/features/patient/Appointment/view/appointment3.dart';
import 'package:vitala_app/features/patient/Appointment/view/wating_list.dart';

class AppointmentScreen2 extends StatefulWidget {
  final String doctorName;
  final String specialty;
  final String initials;
  final Color avatarColor;
  final String imageUrl;

  const AppointmentScreen2({
    super.key,
    required this.doctorName,
    required this.specialty,
    required this.initials,
    required this.avatarColor,
    required this.imageUrl,
  });

  @override
  State<AppointmentScreen2> createState() => _AppointmentScreen2State();
}

class _AppointmentScreen2State extends State<AppointmentScreen2> {

  final AppointmentViewModel _viewModel = AppointmentViewModel();

  int selectedDayIndex = 0;
  String selectedTime = "";
  int currentWeekOffset = 0;

  final List<String> months = [
    "January", "February", "March", "April",
    "May", "June", "July", "August",
    "September", "October", "November", "December"
  ];

  final List<String> weekDayNames = [
    "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"
  ];

  /// أول يوم في الأسبوع المعروض حالياً (يبدأ من اليوم الحقيقي)
  DateTime get _weekStart =>
      DateTime.now().add(Duration(days: currentWeekOffset * 7));

  /// قائمة الأيام الحقيقية للأسبوع المعروض (7 أيام بدءاً من اليوم/الأسبوع الحالي)
  List<DateTime> get weekDates =>
      List.generate(7, (i) => _weekStart.add(Duration(days: i)));

  /// التاريخ المختار فعلياً
  DateTime get selectedDate => weekDates[selectedDayIndex];

  /// الشهر المعروض بناءً على التاريخ المختار
  String get currentMonth => months[selectedDate.month - 1];

  /// قائمة الأيام المعروضة فى الواجهة (مبنية على التواريخ الحقيقية)
  List<Map<String, String>> get days => weekDates
      .map((d) => {
            "day": weekDayNames[d.weekday % 7],
            "date": d.day.toString().padLeft(2, '0'),
          })
      .toList();

  final Map<int, Set<String>> bookedSlotsByDay = {
    2: {
      "10:10 AM", "10:30 AM", "10:50 AM", "11:20 AM", "11:40 AM",
      "02:00 PM", "07:00 PM", "07:20 PM", "07:40 PM", "08:00 PM", "08:20 PM"
    },
    5: {"10:10 AM", "10:50 AM", "11:20 AM", "02:00 PM", "07:20 PM"},
  };

  final List<String> morningSlots = [
    "10:10 AM", "10:30 AM", "10:50 AM", "11:20 AM", "11:40 AM",
  ];

  final List<String> eveningSlots = [
    "02:00 PM", "07:00 PM", "07:20 PM",
    "07:40 PM", "08:00 PM", "08:20 PM",
  ];

  bool _isSlotBooked(String time) =>
      bookedSlotsByDay[selectedDayIndex]?.contains(time) ?? false;

  bool _isDayFullyBooked(int dayIndex) {
    final allSlots = [...morningSlots, ...eveningSlots];
    final booked = bookedSlotsByDay[dayIndex] ?? {};
    return booked.containsAll(allSlots);
  }

  /// يتحقق إن كان الوقت المحدد في يوم معين قد فات بالفعل (بالنسبة لليوم الحالي فقط)
  bool _isPastTime(int dayIndex, String time) {
    final date = weekDates[dayIndex];
    try {
      final parsedTime = DateFormat("hh:mm a").parse(time);
      final slotDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        parsedTime.hour,
        parsedTime.minute,
      );
      return slotDateTime.isBefore(DateTime.now());
    } catch (_) {
      return false;
    }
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
          child: const Icon(Icons.west_rounded, color: Color(0xFF1E2A8C), size: 18),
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
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                widget.imageUrl,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Center(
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
                    Text("4.5", style: TextStyle(fontSize: 12, color: Color(0xFF888AAA))),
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

  Widget _buildMonthSelector() {
    final bool canGoBack = currentWeekOffset > 0;
    return Row(
      children: [
        GestureDetector(
          onTap: canGoBack
              ? () => setState(() {
                    currentWeekOffset--;
                    selectedDayIndex = 0;
                    selectedTime = "";
                  })
              : null,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: canGoBack ? const Color(0xFFF0F4FF) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.chevron_left,
              color: canGoBack ? const Color(0xFF1E2A8C) : Colors.grey.shade300,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(currentMonth,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            )),
        const Spacer(),
        GestureDetector(
          onTap: () => setState(() {
            currentWeekOffset++;
            selectedDayIndex = 0;
            selectedTime = "";
          }),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.chevron_right, color: Color(0xFF1E2A8C), size: 20),
          ),
        ),
      ],
    );
  }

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
            onTap: () => setState(() {
              selectedDayIndex = index;
              selectedTime = "";
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 40,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isFullyBooked
                    ? Colors.grey.shade200
                    : isSelected
                        ? const Color(0xFF1E2A8C)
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
    final bool isPast = _isPastTime(selectedDayIndex, time);
    final bool isDisabled = isBooked || isPast;

    return GestureDetector(
      onTap: isDisabled ? null : () => setState(() => selectedTime = time),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isDisabled
              ? Colors.grey.shade100
              : isSelected
                  ? const Color(0xFF1E2A8C)
                  : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDisabled
                ? Colors.grey.shade300
                : isSelected
                    ? const Color(0xFF1E2A8C)
                    : Colors.grey.shade200,
          ),
          boxShadow: isSelected && !isDisabled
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
                color: isDisabled
                    ? Colors.grey.shade400
                    : isSelected
                        ? Colors.white
                        : const Color(0xFF444466),
                decoration: isDisabled ? TextDecoration.lineThrough : TextDecoration.none,
              ),
            ),
            if (isBooked) ...[
              const SizedBox(width: 4),
              Icon(Icons.lock_outline_rounded, size: 11, color: Colors.grey.shade400),
            ],
            if (isPast && !isBooked) ...[
              const SizedBox(width: 4),
              Icon(Icons.history_rounded, size: 11, color: Colors.grey.shade400),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    final bool isFullyBooked = _isDayFullyBooked(selectedDayIndex);
    final bool isPastSelectedTime =
        selectedTime.isNotEmpty && _isPastTime(selectedDayIndex, selectedTime);
    final bool canConfirm =
        selectedTime.isNotEmpty && !isFullyBooked && !isPastSelectedTime;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _viewModel.isLoading
            ? null
            : canConfirm
                ? () async {
                    if (_isPastTime(selectedDayIndex, selectedTime)) {
                      setState(() => selectedTime = "");
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("This time slot is no longer available. Please choose another time."),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                      return;
                    }

                    final success = await _viewModel.confirmAppointment(
                      doctorName: widget.doctorName,
                      doctorImageUrl: widget.imageUrl,
                      specialty: widget.specialty,
                      date: "$currentMonth ${selectedDate.day.toString().padLeft(2, '0')}, ${selectedDate.year}",
                      time: selectedTime,
                    );

                    if (success && mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Appointment booked successfully!"),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AppointmentScreen3()),
                      );
                    } else if (_viewModel.errorMessage != null && mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(_viewModel.errorMessage!)),
                      );
                    }
                  }
                : isFullyBooked
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => WaitingListScreenpatient(
                              doctorName: widget.doctorName,
                              specialty: widget.specialty,
                            ),
                          ),
                        );
                      }
                    : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isFullyBooked ? const Color(0xFFE53935) : const Color(0xFF1E2A8C),
          disabledBackgroundColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: _viewModel.isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(
                isFullyBooked ? "Join Waiting List" : "Confirm Appointment",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
      ),
    );
  }
}