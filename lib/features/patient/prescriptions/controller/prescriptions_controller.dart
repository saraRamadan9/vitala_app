import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/prescriptions/view/pdf_viewer_screen.dart';
import 'package:vitala_app/features/patient/prescriptions/view/qr_scanner_screen.dart';

class PrescriptionModel {
  final String id;
  final String medicineName;
  final String doctorName;
  final String date;
  final String pdfUrl;

  PrescriptionModel({
    required this.id,
    required this.medicineName,
    required this.doctorName,
    required this.date,
    required this.pdfUrl,
  });

  String get qrData => pdfUrl;
}

class PrescriptionsController {
  static final PrescriptionsController _instance =
      PrescriptionsController._internal();
  factory PrescriptionsController() => _instance;
  PrescriptionsController._internal();

  List<PrescriptionModel> prescriptions = [
    PrescriptionModel(
      id: "1",
      medicineName: "Lisinopril 10mg",
      doctorName: "Dr. Sarah Jenkins",
      date: "Oct 22, 2023",
      // Use HTTPS PDF that supports CORS
      pdfUrl:
          "https://www.africau.edu/images/general/sample.pdf",
    ),
    PrescriptionModel(
      id: "2",
      medicineName: "Amoxicillin 500mg",
      doctorName: "Dr. Robert Chen",
      date: "Sep 15, 2023",
      pdfUrl:
          "https://www.africau.edu/images/general/sample.pdf",
    ),
    PrescriptionModel(
      id: "3",
      medicineName: "Metformin 850mg",
      doctorName: "Dr. Sarah Jenkins",
      date: "Aug 30, 2023",
      pdfUrl:
          "https://www.africau.edu/images/general/sample.pdf",
    ),
  ];

  void openPdf(BuildContext context, PrescriptionModel prescription) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => PdfViewerScreen(
        pdfUrl: prescription.pdfUrl,
        title: prescription.medicineName,  
      ),
    ),
  );
}


  void openQrScanner(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const QrScannerScreen(),
      ),
    );
  }
}
