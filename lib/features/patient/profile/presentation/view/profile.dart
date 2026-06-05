import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/features/patient/profile/controller/profile_controller.dart';

class ProfileView extends StatefulWidget {
  final File? initialImage;

  const ProfileView({super.key, this.initialImage});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final ProfileController controller = ProfileController();

  final TextEditingController ageController = TextEditingController();
  final TextEditingController bloodTypeController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.initialImage != null) {
      controller.profileImage = widget.initialImage;
    }

    ageController.text = controller.age;
    bloodTypeController.text = controller.bloodType;
    weightController.text = controller.weight;
    heightController.text = controller.height;

    ageController.addListener(() => controller.updateAge(ageController.text));
    bloodTypeController.addListener(
        () => controller.updateBloodType(bloodTypeController.text));
    weightController
        .addListener(() => controller.updateWeight(weightController.text));
    heightController
        .addListener(() => controller.updateHeight(heightController.text));
  }

  @override
  void dispose() {
    ageController.dispose();
    bloodTypeController.dispose();
    weightController.dispose();
    heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Profile",
            style: TextStyle(fontWeight: FontWeight.w600)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Stack(
              alignment: Alignment.bottomRight,
              children: [
                ValueListenableBuilder<File?>(
                  valueListenable: controller.profileImageNotifier,
                  builder: (context, image, _) {
                    return CircleAvatar(
                      radius: 65,
                      backgroundImage: image != null
                          ? FileImage(image)
                          : const AssetImage("assets/person.png")
                              as ImageProvider,
                    );
                  },
                ),
                GestureDetector(
                  onTap: () =>
                      controller.uploadProfileImage(() => setState(() {})),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child:
                        const Icon(Icons.edit, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Text("User Name",
                style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("Patient ID: #HE-49201",
                style: TextStyle(fontSize: 15, color: Colors.grey)),

            const SizedBox(height: 30),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.75,
              children: [
                _buildInfoCard("AGE", ageController, "years"),
                _buildInfoCard("BLOOD TYPE", bloodTypeController, ""),
                _buildInfoCard("WEIGHT", weightController, "kg"),
                _buildInfoCard("HEIGHT", heightController, "cm"),
              ],
            ),

            const SizedBox(height: 30),

            _buildMenuItem(Icons.description_outlined, "Medical History",
                controller.goToMedicalHistory),
            _buildMenuItem(Icons.calendar_today_outlined, "My Appointments",
                controller.goToAppointments),
            _buildMenuItem(Icons.shopping_bag_outlined, "My Orders",
                controller.goToOrders),
            _buildMenuItem(Icons.receipt_outlined, "Prescription",
                controller.goToPrescription),
            _buildMenuItem(Icons.account_balance_wallet_outlined,
                "My Wallet", controller.goToWallet),

            const SizedBox(height: 40),

            PrimaryButtonWidget(
              width: double.infinity,
              height: 56,
              textcolor: const Color(0xffDC2626),
              buttontext: "Log Out",
              borderRadius: 12,
              buttonColor: const Color(0xffFEF2F2),
              onpress: () => controller.logout(context),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
      String label, TextEditingController controller, String unit) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: label == "BLOOD TYPE"
                      ? TextInputType.text
                      : TextInputType.number,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    hintText: "—",
                    hintStyle:
                        TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ),
              ),
              if (unit.isNotEmpty)
                Text(
                  unit,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      IconData icon, String title, Function(BuildContext) onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue, size: 26),
        title: Text(title,
            style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 18, color: Colors.grey),
        onTap: () => onTap(context),
      ),
    );
  }
}