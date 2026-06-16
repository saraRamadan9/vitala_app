import 'package:flutter/material.dart';
import 'package:vitala_app/features/doctor/patientappointment/controller/patient_controller.dart';
import 'package:vitala_app/features/doctor/patientappointment/presentation/patient_screen.dart';

class PatientAppointmentFlow extends StatefulWidget {
  const PatientAppointmentFlow({super.key});

  @override
  State<PatientAppointmentFlow> createState() =>
      _PatientAppointmentFlowState();
}

class _PatientAppointmentFlowState
    extends State<PatientAppointmentFlow> {
  final PatientController controller = PatientController();

  int currentPage = 0;

 @override
Widget build(BuildContext context) {
  if (currentPage == 0) {
    return ScheduleScreen(
      controller: controller,
      onOpenPatientDetail: () {
        setState(() {
          currentPage = 1;
        });
      },
    );
  }

  if (currentPage == 1) {
  return PatientDetailScreen(
    controller: controller,
    onBack: () {
      setState(() {
        currentPage = 0;
      });
    },
    onOpenPrescription: () {
      setState(() {
        currentPage = 2;
      });
    },
  );
}

 return PrescriptionScreen(
  controller: controller,
  onBack: () {
    setState(() {
      currentPage = 1;
    });
  },
);
}
void goBack() {
  if (currentPage > 0) {
    setState(() {
      currentPage--;
    });
  }
}
}