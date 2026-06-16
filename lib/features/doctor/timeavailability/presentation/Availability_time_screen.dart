import 'package:flutter/material.dart';

class AvailabilityTimeScreen extends StatefulWidget {
  const AvailabilityTimeScreen({super.key});

  @override
  State<AvailabilityTimeScreen> createState() =>
      _AvailabilityTimeScreenState();
}

class _AvailabilityTimeScreenState extends State<AvailabilityTimeScreen> {
  final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  final Set<String> selectedDays = {'Mon', 'Tue', 'Wed', 'Thu', 'Fri'};

  TimeOfDay morningStart = const TimeOfDay(hour: 8, minute: 0);
  TimeOfDay morningEnd = const TimeOfDay(hour: 12, minute: 0);
  TimeOfDay eveningStart = const TimeOfDay(hour: 16, minute: 0);
  TimeOfDay eveningEnd = const TimeOfDay(hour: 20, minute: 0);

  Future<void> pickTime(Function(TimeOfDay) onSelected, TimeOfDay initialTime) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked != null) {
      onSelected(picked);
    }
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? "AM" : "PM";
    return "$hour:$minute $period";
  }

  // 💡 لوجيك مساعد: تحويل الوقت إلى دقائق ليسهل مقارنته
  int _timeToMinutes(TimeOfDay time) {
    return time.hour * 60 + time.minute;
  }

  // دالة إظهار رسائل الحالة الاحترافية
  void showStatusNotification({required bool isSuccess, required String title, required String message}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: const Duration(seconds: 3),
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
            border: Border.all(
              color: Colors.grey.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 25,
                decoration: BoxDecoration(
                  color: isSuccess ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isSuccess ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSuccess ? Icons.check_circle_rounded : Icons.error_rounded,
                  color: isSuccess ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      message,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xff3F51B5),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Availability Time",
          style: TextStyle(
            color: Color(0xff3F51B5),
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 20,
              child: Icon(Icons.person),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              const Text(
                "SELECT WORKING DAYS",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: days.map((day) {
                  final isSelected = selectedDays.contains(day);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          selectedDays.remove(day);
                        } else {
                          selectedDays.add(day);
                        }
                      });
                    },
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? const Color(0xff3F51B5) : Colors.white,
                        border: Border.all(
                          color: isSelected ? const Color(0xff3F51B5) : Colors.grey.shade300,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          day,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 40),
              const Text(
                "WORKING HOURS",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 15),
              buildTimeTile(
                title: "Morning Start",
                value: formatTime(morningStart),
                onTap: () {
                  pickTime((time) {
                    setState(() {
                      morningStart = time;
                    });
                  }, morningStart);
                },
              ),
              buildTimeTile(
                title: "Morning End",
                value: formatTime(morningEnd),
                onTap: () {
                  pickTime((time) {
                    setState(() {
                      morningEnd = time;
                    });
                  }, morningEnd);
                },
              ),
              buildTimeTile(
                title: "Evening Start",
                value: formatTime(eveningStart),
                onTap: () {
                  pickTime((time) {
                    setState(() {
                      eveningStart = time;
                    });
                  }, eveningStart);
                },
              ),
              buildTimeTile(
                title: "Evening End",
                value: formatTime(eveningEnd),
                onTap: () {
                  pickTime((time) {
                    setState(() {
                      eveningEnd = time;
                    });
                  }, eveningEnd);
                },
              ),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: FloatingActionButton(
                  backgroundColor: const Color(0xff2962FF),
                  onPressed: () {},
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2962FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    // تحويل المواعيد الحالية لدقائق لتنفيذ شروط اللوجيك
                    int morningStartMin = _timeToMinutes(morningStart);
                    int morningEndMin = _timeToMinutes(morningEnd);
                    int eveningStartMin = _timeToMinutes(eveningStart);
                    int eveningEndMin = _timeToMinutes(eveningEnd);

                    // 1️⃣ لوجيك التحقق من اختيار الأيام
                    if (selectedDays.isEmpty) {
                      showStatusNotification(
                        isSuccess: false,
                        title: "Selection Error",
                        message: "Please select at least one working day.",
                      );
                      return; // إيقاف العملية
                    }

                    // 2️⃣ لوجيك التحقق من الفترة الصباحية
                    if (morningStartMin >= morningEndMin) {
                      showStatusNotification(
                        isSuccess: false,
                        title: "Invalid Morning Shift",
                        message: "Morning start time must be before end time.",
                      );
                      return;
                    }

                    // 3️⃣ لوجيك التحقق من تداخل الفترتين الصباحية والمسائية
                    if (morningEndMin >= eveningStartMin) {
                      showStatusNotification(
                        isSuccess: false,
                        title: "Shifts Overlap",
                        message: "Evening shift cannot start before morning shift ends.",
                      );
                      return;
                    }

                    // 4️⃣ لوجيك التحقق من الفترة المسائية
                    if (eveningStartMin >= eveningEndMin) {
                      showStatusNotification(
                        isSuccess: false,
                        title: "Invalid Evening Shift",
                        message: "Evening start time must be before end time.",
                      );
                      return;
                    }

                    // 🎉 إذا مرت جميع الفحوصات بنجاح
                    showStatusNotification(
                      isSuccess: true,
                      title: "Success!",
                      message: "Your availability settings have been saved.",
                    );
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTimeTile({
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xff3F51B5),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}