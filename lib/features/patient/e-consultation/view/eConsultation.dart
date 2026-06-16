import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/patient/e-consultation/view/controller/eConsultation_controller.dart';
import 'chat_consult.dart';

class EConsultation extends StatefulWidget {
  const EConsultation({super.key});

  @override
  State<EConsultation> createState() => _EConsultationState();
}

class _EConsultationState extends State<EConsultation> {
  final EconsultationController controller = EconsultationController();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      setState(() {
        controller.search(searchController.text);
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarycolor,
      appBar: AppBar(
        leading: CustomBackButton(color: AppColors.secandarycolor),
        backgroundColor: AppColors.primarycolor,
        elevation: 0,
        title: const Text("e-Consultation", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              label: "",
              hinttext: "Search by specialization or name",
              hintColor: const Color(0xff94A3B8),
              controller: searchController,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: controller.filteredDoctors.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final doctor = controller.filteredDoctors[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatScreen(
                            doctorId: "doc_${index + 1}",
                            doctorName: doctor["name"]!,
                            doctorImage: doctor["image"]!, // نفس الصورة من القائمة
                          ),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                            image: DecorationImage(
                              image: AssetImage(doctor["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Text(
                            doctor["name"]!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}