import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/features/patient/Appointment/view/appointment2.dart';
import 'package:vitala_app/features/patient/Appointment/view/search.dart';

class HomeAppointment extends StatefulWidget {
  const HomeAppointment({super.key});

  @override
  State<HomeAppointment> createState() => _HomeAppointmentState();
}

class _HomeAppointmentState extends State<HomeAppointment> {
  bool showAllCategories = false;
  bool showAllDoctors = false;
  String selectedCategory = "";

  final List<Map<String, dynamic>> categories = [
    {
      "name": "Pediatrician",
      "icon": Icons.child_care,
      "color": const Color(0xFFFF6B8A),
    },
    {
      "name": "Neurosurgeon",
      "icon": Icons.psychology,
      "color": const Color(0xFF9C27B0),
    },
    {
      "name": "Cardiologist",
      "icon": Icons.favorite,
      "color": const Color(0xFFE53935),
    },
    {
      "name": "Psychiatrist",
      "icon": Icons.self_improvement,
      "color": const Color(0xFF00897B),
    },
    {
      "name": "Dentist",
      "icon": Icons.medical_services,
      "color": const Color(0xFF1976D2),
    },
    {
      "name": "Orthopedic",
      "icon": Icons.accessibility_new,
      "color": const Color(0xFFFF8F00),
    },
  ];

  final List<Map<String, dynamic>> doctors = [
    {
      "name": "Dr. Nancy Waleed",
      "specialty": "Cardiologist",
      "experience": "10 Years",
      "patients": "1.00K",
      "rating": 4.5,
      "color": const Color(0xFFE3F0FF),
      "avatarColor": const Color(0xFF1E2A8C),
      "initials": "NW",
      "imageUrl": "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Michael Shahata",
      "specialty": "Cardiologist",
      "experience": "7 Years",
      "patients": "2.7K",
      "rating": 4.3,
      "color": const Color(0xFFE8F5E9),
      "avatarColor": const Color(0xFF2E7D32),
      "initials": "MS",
      "imageUrl": "https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Sara Ahmed",
      "specialty": "Neurosurgeon",
      "experience": "6 Years",
      "patients": "700",
      "rating": 4.0,
      "color": const Color(0xFFF3E5F5),
      "avatarColor": const Color(0xFF7B1FA2),
      "initials": "SA",
      "imageUrl": "https://png.pngtree.com/png-vector/20250415/ourmid/pngtree-female-doctor-portrait-in-white-png-image_15971053.png",
    },
    {
      "name": "Dr. Ali Hassan",
      "specialty": "Dentist",
      "experience": "12 Years",
      "patients": "2.1K",
      "rating": 4.8,
      "color": const Color(0xFFFFF8E1),
      "avatarColor": const Color(0xFFF57F17),
      "initials": "AH",
      "imageUrl": "https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Mona Tarek",
      "specialty": "Pediatrician",
      "experience": "9 Years",
      "patients": "3.2K",
      "rating": 4.7,
      "color": const Color(0xFFFFE4EC),
      "avatarColor": const Color(0xFFC62828),
      "initials": "MT",
      "imageUrl": "https://images.unsplash.com/photo-1614608682850-e0d6ed316d47?w=300&h=300&fit=crop&q=80",
    },
    {
      "name": "Dr. Karim Nasser",
      "specialty": "Psychiatrist",
      "experience": "5 Years",
      "patients": "500",
      "rating": 4.1,
      "color": const Color(0xFFE0F7FA),
      "avatarColor": const Color(0xFF00695C),
      "initials": "KN",
      "imageUrl": "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=300&h=300&fit=crop&q=80",
    },
  ];

  List<Map<String, dynamic>> get filteredDoctors {
    if (selectedCategory.isEmpty) return doctors;
    return doctors.where((d) => d["specialty"] == selectedCategory).toList();
  }

  void _goToAppointment(Map<String, dynamic> doc) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AppointmentScreen2(
          doctorName: doc["name"],
          specialty: doc["specialty"],
          initials: doc["initials"],
          avatarColor: doc["avatarColor"],
          imageUrl: doc["imageUrl"],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0F4FF),
        elevation: 0,
        leading: IconButton(
  icon: const Icon(Icons.arrow_back),
  onPressed: () {
    if (context.canPop()) {
      context.pop(); // يرجع خطوة لورا
    } else {
      context.go('/home'); // fallback لو مفيش stack يرجع
    }
  },
),
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "Find Your\n",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF444466),
                ),
              ),
              TextSpan(
                text: "Specialist",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2A8C),
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DoctorListScreen(),
                ),
              );
            },
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF0F4FF),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildBannerScroll(),
            const SizedBox(height: 20),
            _buildSectionTitle("Categories", showAllCategories, () {
              setState(() => showAllCategories = !showAllCategories);
            }),
            const SizedBox(height: 10),
            _buildCategories(),
            const SizedBox(height: 20),
            _buildSectionTitle("Available Doctor", showAllDoctors, () {
              setState(() => showAllDoctors = !showAllDoctors);
            }),
            const SizedBox(height: 10),
            _buildDoctors(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerScroll() {
    return _doctorBanner(
      title: "Looking For Your Desire Specialist Doctor?",
      name: "Dr. Ibrahim Ahmed",
      subtitle: "Heart specialist • Good Health Clinic",
    );
  }

  Widget _doctorBanner({
    required String title,
    required String name,
    required String subtitle,
    Color bgColor = const Color(0xFF1E2A8C),
  }) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: 3,
                  height: 32,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.person,
              color: Colors.white.withValues(alpha: 0.6),
              size: 48,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool expanded, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E),
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2A8C).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              expanded ? "Close" : "See All",
              style: const TextStyle(
                color: Color(0xFF1E2A8C),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    final displayList = showAllCategories
        ? categories
        : categories.take(5).toList();

    return SizedBox(
      height: 95,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: displayList.length,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final cat = displayList[index];
          final bool isSelected = selectedCategory == cat["name"];

          return GestureDetector(
            onTap: () => setState(() => selectedCategory = cat["name"]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (cat["color"] as Color)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: isSelected
                              ? (cat["color"] as Color).withValues(alpha: 0.35)
                              : Colors.black.withValues(alpha: 0.06),
                          blurRadius: isSelected ? 10 : 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      cat["icon"] as IconData,
                      color: isSelected ? Colors.white : cat["color"] as Color,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cat["name"],
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w400,
                      color: isSelected
                          ? const Color(0xFF1E2A8C)
                          : const Color(0xFF666688),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDoctors() {
    final docs = filteredDoctors;

    if (docs.isEmpty) {
      return Container(
        height: 100,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded, color: Colors.grey[400], size: 32),
            const SizedBox(height: 8),
            Text(
              "No doctors found for $selectedCategory",
              style: TextStyle(color: Colors.grey[500], fontSize: 13),
            ),
          ],
        ),
      );
    }

    if (showAllDoctors) {
      return Column(
        children: docs
            .map(
              (doc) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _doctorCardWide(doc),
              ),
            )
            .toList(),
      );
    }

    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: docs.length,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 12),
          child: _doctorCardCompact(docs[index]),
        ),
      ),
    );
  }

  Widget _doctorCardCompact(Map<String, dynamic> doc) {
    return GestureDetector(
      onTap: () => _goToAppointment(doc),
      child: Container(
        width: 155,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: (doc["avatarColor"] as Color).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    doc["imageUrl"] as String,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Center(
                      child: Text(
                        doc["initials"],
                        style: TextStyle(
                          color: doc["avatarColor"] as Color,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              doc["name"],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Color(0xFF1A1A2E),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              doc["specialty"],
              style: const TextStyle(color: Color(0xFF888AAA), fontSize: 11),
            ),
            const SizedBox(height: 6),
            _starRow(doc["rating"]),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.access_time, size: 11, color: Color(0xFF888AAA)),
                const SizedBox(width: 3),
                Text(
                  doc["experience"],
                  style: const TextStyle(fontSize: 10, color: Color(0xFF888AAA)),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(Icons.people_outline, size: 11, color: Color(0xFF888AAA)),
                const SizedBox(width: 3),
                Text(
                  "${doc["patients"]} Patients",
                  style: const TextStyle(fontSize: 10, color: Color(0xFF888AAA)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _doctorCardWide(Map<String, dynamic> doc) {
    return GestureDetector(
      onTap: () => _goToAppointment(doc),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: (doc["avatarColor"] as Color).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  doc["imageUrl"] as String,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(
                    child: Text(
                      doc["initials"],
                      style: TextStyle(
                        color: doc["avatarColor"] as Color,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doc["name"],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    doc["specialty"],
                    style: const TextStyle(
                      color: Color(0xFF888AAA),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _starRow(doc["rating"]),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _pill(Icons.access_time, doc["experience"]),
                const SizedBox(height: 4),
                _pill(Icons.people_outline, "${doc["patients"]} Patients"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _starRow(double rating) {
    return Row(
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return const Icon(Icons.star, color: Color(0xFFFFB300), size: 13);
        } else if (i < rating) {
          return const Icon(Icons.star_half, color: Color(0xFFFFB300), size: 13);
        } else {
          return const Icon(Icons.star_border, color: Color(0xFFFFB300), size: 13);
        }
      }),
    );
  }

  Widget _pill(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: const Color(0xFF1E2A8C)),
          const SizedBox(width: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF1E2A8C),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}