import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/Appointment/view/appointment2.dart';

class DoctorListScreen extends StatefulWidget {
  const DoctorListScreen({super.key});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> doctors = [
    {
      "name": "Dr. Nancy Waleed",
      "specialty": "Cardiologist",
      "initials": "NW",
      "avatarColor": const Color(0xFF1E2A8C),
      "imageUrl": "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Michael Shahata",
      "specialty": "Cardiologist",
      "initials": "MS",
      "avatarColor": const Color(0xFF2E7D32),
      "imageUrl": "https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Sara Ahmed",
      "specialty": "Neurosurgeon",
      "initials": "SA",
      "avatarColor": const Color(0xFF7B1FA2),
      "imageUrl": "https://png.pngtree.com/png-vector/20250415/ourmid/pngtree-female-doctor-portrait-in-white-png-image_15971053.png",
    },
    {
      "name": "Dr. Ali Hassan",
      "specialty": "Dentist",
      "initials": "AH",
      "avatarColor": const Color(0xFFF57F17),
      "imageUrl": "https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Mona Tarek",
      "specialty": "Pediatrician",
      "initials": "MT",
      "avatarColor": const Color(0xFFC62828),
      "imageUrl": "https://images.unsplash.com/photo-1614608682850-e0d6ed316d47?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Karim Nasser",
      "specialty": "Psychiatrist",
      "initials": "KN",
      "avatarColor": const Color(0xFF00695C),
      "imageUrl": "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=300&h=300&fit=crop&q=80",
    },
  ];

  List<Map<String, dynamic>> filteredDoctors = [];

  @override
  void initState() {
    super.initState();
    filteredDoctors = doctors;
  }

  Timer? _debounce;

  void searchDoctor(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      final input = query.trim().toLowerCase();

      setState(() {
        filteredDoctors = doctors.where((doc) {
          final name = (doc["name"] as String).toLowerCase();
          final specialty = (doc["specialty"] as String).toLowerCase();

          return name.contains(input) || specialty.contains(input);
        }).toList();
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _goToAppointment(Map<String, dynamic> doc) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AppointmentScreen2(
          doctorName: doc["name"],
          specialty: doc["specialty"],
          initials: doc["initials"],
avatarColor: (doc["avatarColor"] as Color?) ?? Colors.blue,          imageUrl: doc["imageUrl"],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Doctors")),
      body: Column(
        children: [
          //  Search Bar
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              onChanged: searchDoctor,
              decoration: InputDecoration(
                hintText: "Search doctor...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          //  Doctor List
          Expanded(
            child: filteredDoctors.isEmpty
                ? const Center(
                    child: Text("No doctors found"),
                  )
                : ListView.builder(
                    itemCount: filteredDoctors.length,
                    itemBuilder: (context, index) {
                      final doctor = filteredDoctors[index];

                      return ListTile(
                        onTap: () => _goToAppointment(doctor),
                        leading: CircleAvatar(
                          backgroundColor: (doctor["avatarColor"] as Color).withValues(alpha: 0.15),
                          backgroundImage: NetworkImage(doctor["imageUrl"] as String),
                          onBackgroundImageError: (_, __) {},
                          child: Text(
                            doctor["initials"] as String,
                            style: TextStyle(
                              color: doctor["avatarColor"] as Color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(doctor["name"] as String),
                        subtitle: Text(doctor["specialty"] as String),
                        trailing: const Icon(Icons.chevron_right),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}