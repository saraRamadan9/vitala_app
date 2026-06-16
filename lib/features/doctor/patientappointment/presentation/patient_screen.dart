import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/features/doctor/patientappointment/controller/patient_controller.dart';

// ===========================================================================
// Shared design tokens
// ===========================================================================
const Color kPrimaryColor = Color(0xFF1A56DB);
const Color kBackgroundColor = Color(0xFFF3F5F9);
const Color kCardColor = Colors.white;
const Color kTextGray = Color(0xFF8A93A3);
const Color kTextDark = Color(0xFF1F2937);
const Color kBorderColor = Color(0xFFE7EAF0);
const Color kAllergyBg = Color(0xFFFDECEC);
const Color kAllergyText = Color(0xFFE0524C);
const Color kBadgeBg = Color(0xFFE7EFFD);
const Color kAvailableColor = Color(0xFF22C55E);
const Color kObservationBg = Color(0xFFFEF3E0);
const Color kObservationText = Color(0xFFE8A23D);

final BoxShadow kCardShadow = BoxShadow(
  color: Colors.black.withOpacity(0.04),
  blurRadius: 12,
  offset: const Offset(0, 4),
);

// ===========================================================================
// Small shared widgets
// ===========================================================================

/// Uppercase small gray section title (e.g. "APPOINTMENT DETAILS")
class SectionLabel extends StatelessWidget {
  final String text;
  final Widget? trailing;
  const SectionLabel(this.text, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: kTextGray,
            letterSpacing: 0.6,
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// White rounded card used across the app
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Border? border;
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.color,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? kCardColor,
        borderRadius: BorderRadius.circular(14),
        border: border,
        boxShadow: [kCardShadow],
      ),
      child: child,
    );
  }
}

/// Generic top bar with back arrow + blue title, used in Patient Detail
/// and Prescription screens.
class ScreenHeader extends StatelessWidget {
  final String title;
  const ScreenHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => context.pop(),
          borderRadius: BorderRadius.circular(20),
          child: const Padding(
            padding: EdgeInsets.all(6.0),
            child: Icon(Icons.arrow_back, color: kPrimaryColor, size: 22),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          title,
          style: const TextStyle(
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ],
    );
  }
}

/// Draws a dashed-border rounded rectangle (used for the "AVAILABLE" slot)
class DashedBorderContainer extends StatelessWidget {
  final Widget child;
  final Color color;
  final double radius;
  const DashedBorderContainer({
    super.key,
    required this.child,
    required this.color,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(color: color, radius: radius),
      child: child,
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;
  _DashedBorderPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    const dashWidth = 5.0;
    const dashSpace = 4.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ===========================================================================
// 1) SCHEDULE SCREEN
// ===========================================================================
class ScheduleScreen extends StatefulWidget {
  final PatientController controller;
  final VoidCallback onOpenPatientDetail;

  const ScheduleScreen({
    super.key, 
  required this.controller,
  required this.onOpenPatientDetail,
});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late PatientController controller;

  @override
  void initState() {
    super.initState();
    controller = widget.controller;
    controller.onStateChanged = () {
      if (mounted) setState(() {});
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Schedule',
                style: TextStyle(
                  fontSize: 15,
                  color: kTextGray,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _buildCalendarCard(),
              const SizedBox(height: 16),
              Expanded(child: _buildAppointmentList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarCard() {
    return AppCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: controller.previousWeek,
                child: const Icon(Icons.chevron_left, color: kTextGray),
              ),
              Text(
                controller.currentMonth,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: kTextDark,
                ),
              ),
              GestureDetector(
                onTap: controller.nextWeek,
                child: const Icon(Icons.chevron_right, color: kTextGray),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(controller.weekDays.length, (index) {
              final day = controller.weekDays[index];
              final bool isSelected = index == controller.selectedDayIndex;
              return GestureDetector(
                onTap: () => controller.selectDay(index),
                child: Column(
                  children: [
                    Text(
                      day['day']!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: kTextGray,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            isSelected ? kPrimaryColor : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        day['date']!,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? Colors.white : kTextDark,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentList() {
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: controller.appointments.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final appt = controller.appointments[index];
        final bool isAvailable = appt['isAvailable'] == true;
        return isAvailable
            ? _buildAvailableSlot(appt)
            : _buildAppointmentTile(appt, index);
      },
    );
  }

  Widget _buildAppointmentTile(Map<String, dynamic> appt, int index) {
    return GestureDetector(
      onTap: widget.onOpenPatientDetail,
      child: Container(
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(12),
          border: const Border(
            left: BorderSide(color: kPrimaryColor, width: 4),
          ),
          boxShadow: [kCardShadow],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              child: Text(
                appt['time'],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: kTextDark,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appt['name'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: kTextDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    appt['type'],
                    style: const TextStyle(fontSize: 12, color: kTextGray),
                  ),
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: kBadgeBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                appt['duration'],
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => controller.cancelAppointment(index),
              child: Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Icon(Icons.close, size: 12, color: Colors.red.shade400),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableSlot(Map<String, dynamic> appt) {
    return DashedBorderContainer(
      color: kAvailableColor.withOpacity(0.5),
      radius: 12,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              child: Text(
                appt['time'],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: kTextGray,
                ),
              ),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'AVAILABLE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: kAvailableColor,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 64),
          ],
        ),
      ),
    );
  }
}

// ===========================================================================
// 2) PATIENT DETAIL SCREEN
// ===========================================================================
class PatientDetailScreen extends StatefulWidget {
  final PatientController controller;
  final VoidCallback onOpenPrescription;
  final VoidCallback onBack;

  const PatientDetailScreen({super.key, 
  required this.controller,  
  required this.onOpenPrescription,
      required this.onBack,

});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  late PatientController controller;

  @override
  void initState() {
    super.initState();
    controller = widget.controller;
    controller.onStateChanged = () {
      if (mounted) setState(() {});
    };
  }

  @override
  Widget build(BuildContext context) {
    final patient = controller.patient;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
  children: [
    InkWell(
     onTap: widget.onBack,
      child: const Icon(Icons.arrow_back),
    ),
    const SizedBox(width: 8),
    const Text('Patient Detail'),
  ],
),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 16),
                  children: [
                    _patientHeaderCard(patient),
                    const SizedBox(height: 12),
                    _statsGrid(patient),
                    const SizedBox(height: 18),
                    const SectionLabel('APPOINTMENT DETAILS'),
                    const SizedBox(height: 8),
                    _appointmentDetailsCard(patient),
                    const SizedBox(height: 18),
                    const SectionLabel('GENERAL HISTORY'),
                    const SizedBox(height: 8),
                    _medicationsCard(patient),
                    const SizedBox(height: 10),
                    _allergiesCard(patient),
                    const SizedBox(height: 18),
                    SectionLabel(
                      'INTERNAL MEDICINE',
                      trailing: const Icon(Icons.edit_note,
                          color: kPrimaryColor, size: 18),
                    ),
                    const SizedBox(height: 8),
                    _internalMedicineCard(patient),
                    const SizedBox(height: 22),
                    _startConsultationButton(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _patientHeaderCard(Map<String, dynamic> patient) {
    return AppCard(
      border: const Border(
        left: BorderSide(color: kPrimaryColor, width: 4),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kBadgeBg,
            ),
            child: const Icon(Icons.person, color: kPrimaryColor, size: 26),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PATIENT',
                style: TextStyle(
                  fontSize: 10,
                  color: kTextGray,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                patient['name'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: kTextDark,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                patient['id'],
                style: const TextStyle(fontSize: 12, color: kTextGray),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statsGrid(Map<String, dynamic> patient) {
    return Row(
      children: [
        Expanded(
          child: _statBox('AGE', patient['age']),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statBox('BLOOD TYPE', patient['bloodType']),
        ),
      ],
    );
  }

  Widget _statBox(String label, String value) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: kTextGray,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: kTextDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _appointmentDetailsCard(Map<String, dynamic> patient) {
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DATE',
                  style: TextStyle(
                    fontSize: 10,
                    color: kTextGray,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  patient['appointmentDate'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: kTextDark,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TIME',
                  style: TextStyle(
                    fontSize: 10,
                    color: kTextGray,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  patient['appointmentTime'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: kTextDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _medicationsCard(Map<String, dynamic> patient) {
    return AppCard(
      border: const Border(left: BorderSide(color: kPrimaryColor, width: 4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.medication_outlined, size: 16, color: kPrimaryColor),
              SizedBox(width: 6),
              Text(
                'Regular Medications',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: kBadgeBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              patient['medications'],
              style: const TextStyle(fontSize: 12, color: kTextDark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _allergiesCard(Map<String, dynamic> patient) {
    return AppCard(
      border: const Border(left: BorderSide(color: kAllergyText, width: 4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded,
                  size: 16, color: kAllergyText),
              const SizedBox(width: 6),
              const Text(
                'Known Allergies',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kAllergyText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: kAllergyBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              patient['allergies'],
              style: const TextStyle(fontSize: 12, color: kAllergyText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _internalMedicineCard(Map<String, dynamic> patient) {
    final conditions =
        patient['conditions'] as List<Map<String, dynamic>>;

    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: List.generate(conditions.length, (index) {
          final cond = conditions[index];
          final bool isObservation = cond['status'] == 'OBSERVATION';
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              border: index != conditions.length - 1
                  ? const Border(
                      bottom: BorderSide(color: kBorderColor, width: 1),
                    )
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  cond['name'],
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kTextDark,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isObservation ? kObservationBg : kBadgeBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    cond['status'],
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: isObservation ? kObservationText : kPrimaryColor,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _startConsultationButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () {
  controller.startConsultation();
  widget.onOpenPrescription();
},
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        icon: const Icon(Icons.play_circle_outline, size: 20),
        label: const Text(
          'Start Consultation',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
    );
  }
}

// ===========================================================================
// 3) PRESCRIPTION SCREEN
// ===========================================================================
class PrescriptionScreen extends StatefulWidget {
  final PatientController controller;
  final VoidCallback onBack;
  const PrescriptionScreen({
    super.key,
   required this.controller,  
    required this.onBack,
});

  @override
  State<PrescriptionScreen> createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {
  late PatientController controller;

  late TextEditingController _dateCtrl;
  late TextEditingController _medicationCtrl;
  late TextEditingController _dosageCtrl;
  late TextEditingController _durationCtrl;
  late TextEditingController _instructionsCtrl;

  final List<String> _frequencyOptions = const [
    'Once daily',
    'Twice daily',
    'Three times daily',
    'As needed',
  ];

  @override
  void initState() {
    super.initState();
    controller = widget.controller;
    controller.onStateChanged = () {
      if (mounted) setState(() {});
    };

    _dateCtrl = TextEditingController(text: controller.prescriptionDate);
    _medicationCtrl = TextEditingController(text: controller.medicationName);
    _dosageCtrl = TextEditingController(text: controller.dosage);
    _durationCtrl = TextEditingController(text: controller.duration);
    _instructionsCtrl =
        TextEditingController(text: controller.additionalInstructions);
  }

  @override
  void dispose() {
    _dateCtrl.dispose();
    _medicationCtrl.dispose();
    _dosageCtrl.dispose();
    _durationCtrl.dispose();
    _instructionsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      final formatted =
          '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
      _dateCtrl.text = formatted;
      controller.updatePrescriptionDate(formatted);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
Row(
  children: [
    InkWell(
      onTap: widget.onBack,
      child: const Icon(Icons.arrow_back),
    ),
    const SizedBox(width: 8),
    const Text('Prescription'),
  ],
),              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 16),
                  children: [
                    _fieldLabel('Date'),
                    const SizedBox(height: 6),
                    _dateField(),
                    const SizedBox(height: 20),
                    const SectionLabel('MEDICATION DETAILS'),
                    const SizedBox(height: 12),
                    _fieldLabel('Medication Name'),
                    const SizedBox(height: 6),
                    _textField(
                      controllerField: _medicationCtrl,
                      hint: 'e.g. Amoxicillin',
                      onChanged: controller.updateMedicationName,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _fieldLabel('Dosage'),
                              const SizedBox(height: 6),
                              _textField(
                                controllerField: _dosageCtrl,
                                hint: 'e.g. 500mg',
                                onChanged: controller.updateDosage,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _fieldLabel('Duration'),
                              const SizedBox(height: 6),
                              _textField(
                                controllerField: _durationCtrl,
                                hint: 'e.g. 7 days',
                                onChanged: controller.updateDuration,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _fieldLabel('Frequency'),
                    const SizedBox(height: 6),
                    _frequencyDropdown(),
                    const SizedBox(height: 16),
                    _fieldLabel('Additional Instructions'),
                    const SizedBox(height: 6),
                    _textField(
                      controllerField: _instructionsCtrl,
                      hint: 'Take with food, avoid alcohol, etc.',
                      onChanged: controller.updateAdditionalInstructions,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 24),
                    _saveButton(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: kTextDark,
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: kTextGray, fontSize: 13),
      filled: true,
      fillColor: kCardColor,
      suffixIcon: suffixIcon,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kBorderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kBorderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kPrimaryColor),
      ),
    );
  }

  Widget _dateField() {
    return TextField(
      controller: _dateCtrl,
      readOnly: true,
      onTap: _pickDate,
      style: const TextStyle(fontSize: 13, color: kTextDark),
      decoration: _inputDecoration(
        hint: 'MM/DD/YYYY',
        suffixIcon: const Icon(Icons.calendar_today_outlined,
            size: 18, color: kTextGray),
      ),
    );
  }

  Widget _textField({
    required TextEditingController controllerField,
    required String hint,
    required void Function(String) onChanged,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controllerField,
      maxLines: maxLines,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 13, color: kTextDark),
      decoration: _inputDecoration(hint: hint),
    );
  }

  Widget _frequencyDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kBorderColor),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: controller.frequency,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: kTextGray),
          style: const TextStyle(fontSize: 13, color: kTextDark),
          items: _frequencyOptions
              .map((option) =>
                  DropdownMenuItem(value: option, child: Text(option)))
              .toList(),
          onChanged: (value) {
            if (value != null) controller.updateFrequency(value);
          },
        ),
      ),
    );
  }

  Widget _saveButton() {
  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton.icon(
      onPressed: () {
        controller.savePrescription();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Prescription saved')),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
      icon: const Icon(Icons.save_outlined, size: 20),
      label: const Text(
        'Save Prescription',
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    ),
  );
}
}