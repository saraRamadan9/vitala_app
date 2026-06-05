import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  Widget _buildSection({
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff1D2190),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1D2190),
        elevation: 0,
        title: const Text(
          "Privacy Policy",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Vitala App Privacy Policy",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xff1D2190),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Last updated: 2026",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),

            _buildSection(
              title: "1. Information We Collect",
              content:
                  "We may collect basic information such as email, encrypted password, and role selection (Patient, Doctor, Pharmacist, Admin).",
            ),

            _buildSection(
              title: "2. How We Use Your Information",
              content:
                  "We use your data to manage your account, provide personalized healthcare features, and improve app experience.",
            ),

            _buildSection(
              title: "3. Data Protection",
              content:
                  "We take security seriously. Passwords are encrypted, data is not sold, and everything is stored securely.",
            ),

            _buildSection(
              title: "4. Medical Disclaimer",
              content:
                  "Vitala does not replace professional medical advice. Always consult a doctor for medical decisions.",
            ),

            _buildSection(
              title: "5. Third-Party Services",
              content:
                  "We may use services like Google Sign-In, which have their own privacy policies.",
            ),

            _buildSection(
              title: "6. User Rights",
              content:
                  "You can access, update, or delete your data anytime.",
            ),

            _buildSection(
              title: "7. Changes to Policy",
              content:
                  "We may update this policy from time to time.",
            ),

            _buildSection(
              title: "8. Contact Us",
              content:
                  "support@vitala.app",
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                "By using Vitala, you agree to this Privacy Policy.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}