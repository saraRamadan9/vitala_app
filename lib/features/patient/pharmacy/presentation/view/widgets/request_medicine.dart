import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/request_Controller.dart';

class RequestMedicineScreen extends StatefulWidget {
  const RequestMedicineScreen({super.key});

  @override
  State<RequestMedicineScreen> createState() => _RequestMedicineScreenState();
}

class _RequestMedicineScreenState extends State<RequestMedicineScreen> {
  final controller = RequestMedicineController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.primarycolor),
        title: const Text(
          "Request Medicine",
          style: TextStyle(
            color: AppColors.primarycolor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Vitala will notify you as soon as we source it for you from our network.",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                // Medicine Name
                CustomTextField(
                  label: "MEDICINE NAME",
                  hinttext: "panadal advanced",
                  controller: controller.medicineNameController,
                  prefixIcon: const Icon(Icons.medication_outlined,
                      color: AppColors.primarycolor),
                ),

                const SizedBox(height: 24),

                // Upload Prescription
                Text(
                  "UPLOAD PRESCRIPTION",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8),

                GestureDetector(
                  onTap: () async {
                    await controller.pickImage();
                    setState(() {});
                  },
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primarycolor.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: controller.selectedImage == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.cloud_upload_outlined,
                                size: 48,
                                color: AppColors.primarycolor.withOpacity(0.7),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Tap to upload image",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              controller.selectedImage!,
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 24),

                CustomTextField(
                  label: "ADDITIONAL NOTES",
                  hinttext:
                      "Mention any specific brand preferences or instructions...",
                  controller: controller.notesController,
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Notify me when available",
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    Switch(
                      value: controller.notifyWhenAvailable,
                      onChanged: (value) {
                        setState(() {
                          controller.toggleNotify(value);
                        });
                      },
                      activeThumbColor: AppColors.primarycolor,
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: PrimaryButtonWidget(
                    fontsize: 16,
                    buttontext: "Submit Request",
                    buttonColor: const Color(0xff2196F3),
                    textcolor: Colors.white,
                    onpress: () async {
                      bool success = await controller.submitRequest();
                      if (success && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Request submitted successfully!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}