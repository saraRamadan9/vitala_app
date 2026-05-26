import 'dart:async';

import 'package:flutter/material.dart';

class DoctorListScreen extends StatefulWidget {
  const DoctorListScreen({super.key});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  TextEditingController searchController = TextEditingController();

  List<Map<String, String>> doctors = [
    {"name": "Dr. Michael", "specialty": "Cardiology"},
    {"name": "Dr. Sarah", "specialty": "Dermatology"},
    {"name": "Dr. Ahmed", "specialty": "Neurology"},
    {"name": "Dr. Laila", "specialty": "Pediatrics"},
  ];

  List<Map<String, String>> filteredDoctors = [];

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
          final name = doc["name"]!.toLowerCase();
          final specialty = doc["specialty"]!.toLowerCase();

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
                prefixIcon: Icon(Icons.search),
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
                  leading: CircleAvatar(
                    child: Text(doctor["name"]![3]),
                  ),
                  title: Text(doctor["name"]!),
                  subtitle: Text(doctor["specialty"]!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}