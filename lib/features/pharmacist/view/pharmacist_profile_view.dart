// ─────────────────────────────────────────────
//  Pharmacist Feature — Profile View
// ─────────────────────────────────────────────

import 'dart:io';
import 'package:flutter/material.dart';
import '../controller/pharmacist_controller.dart';
import '../controller/pharmacist_logic.dart';

class PharmacistProfileView extends StatefulWidget {
  const PharmacistProfileView({super.key});

  @override
  State<PharmacistProfileView> createState() => _PharmacistProfileViewState();
}

class _PharmacistProfileViewState extends State<PharmacistProfileView> {
  late final PharmacistLogic _logic;
  late final PharmacistController _controller;
  late final TextEditingController _nameController;
  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    _logic = PharmacistLogic();
    _controller = PharmacistController(logic: _logic);
    _nameController =
        TextEditingController(text: _logic.pharmacist.name);
    _logic.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _logic.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final file = await _controller.pickImageFromGallery();
    if (file != null) {
      setState(() => _pickedImage = file);
      _logic.updateProfileImage(file.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E3A8A)),
          onPressed: () => _controller.goBack(context),
        ),
        title: const Text('Profile',
            style: TextStyle(
                color: Color(0xFF1E3A8A),
                fontWeight: FontWeight.bold,
                fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ── Avatar ──
            Center(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.blue.shade100, width: 3)),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: const Color(0xFFDBEAFE),
                      backgroundImage: _pickedImage != null
                          ? FileImage(_pickedImage!)
                          : null,
                      child: _pickedImage == null
                          ? const Icon(Icons.person,
                              size: 55, color: Color(0xFF1E3A8A))
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: const CircleAvatar(
                          radius: 14,
                          backgroundColor: Color(0xFF1E3A8A),
                          child: Icon(Icons.add,
                              color: Colors.white, size: 16)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Name ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: _nameController,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E3A8A)),
                decoration: const InputDecoration(
                    border: InputBorder.none, isDense: true),
                onChanged: _logic.updateProfileName,
              ),
            ),
            const Text('PHARMACIST',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1)),
            const SizedBox(height: 40),

            // ── Menu Options ──
            _buildOption(Icons.inventory_2_outlined, 'Inventory', () {}),
            _buildOption(Icons.bar_chart_outlined, 'Analytics (Manager)',
                () => _controller.goToManager(context)),
            _buildOption(Icons.account_balance_wallet_outlined, 'Earnings', () {}),
            _buildOption(Icons.notifications_none_outlined, 'Notifications', () {}),

            const SizedBox(height: 40),

            // ── Logout ──
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _controller.logout(context),
                icon: const Icon(Icons.logout,
                    color: Color(0xFFC2410C), size: 18),
                label: const Text('Log Out',
                    style: TextStyle(
                        color: Color(0xFFC2410C),
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFEDD5),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.01),
                blurRadius: 10,
                spreadRadius: 2)
          ]),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: ListTile(
            leading: Icon(icon, color: Colors.blueGrey.shade700),
            title: Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    fontSize: 15)),
            trailing:
                Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ),
        ),
      ),
    );
  }
}
