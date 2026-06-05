import 'package:flutter/material.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/features/patient/medicalhistory/controller/controller.dart';

class MedicalHistoryHomeView extends StatefulWidget {
  const MedicalHistoryHomeView({super.key});

  @override
  State<MedicalHistoryHomeView> createState() => _MedicalHistoryHomeViewState();
}

class _MedicalHistoryHomeViewState extends State<MedicalHistoryHomeView> {
  final MedicalHistoryController controller = MedicalHistoryController();
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(
    selectedCategory == null
        ? "General History"
        : "$selectedCategory History",
  ),
  backgroundColor: Colors.white,
  foregroundColor: Colors.black,
  elevation: 0,
  leading: const CustomBackButton(),
  actions: selectedCategory != null
      ? [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              setState(() {
                selectedCategory = null;
              });
            },
          ),
        ]
      : null,
),
      body: selectedCategory == null ? _buildGeneralHistory() : _buildCategoryHistory(),
    );
  }

  // ==================== General History ====================
  Widget _buildGeneralHistory() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("REGULAR MEDICATIONS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          ...controller.medications.asMap().entries.map((entry) {
            final index = entry.key;
            final med = entry.value;
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.medication, color: Colors.blue),
                title: Text(med["name"] ?? ""),
                subtitle: Text("${med["dose"]} • ${med["frequency"]}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => setState(() => controller.removeMedication(index)),
                ),
              ),
            );
          }),

          // Add Medication Button
          GestureDetector(
            onTap: _showAddMedicationDialog,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline, color: Colors.blue),
                  SizedBox(width: 8),
                  Text("Add Medication", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Known Allergies
          const Text("KNOWN ALLERGIES", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: controller.allergies.map((allergy) => Chip(
              label: Text(allergy),
              deleteIcon: const Icon(Icons.close, size: 18),
              onDeleted: () => setState(() => controller.removeAllergy(allergy)),
            )).toList(),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: _showAddAllergyDialog,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, color: Colors.blue, size: 20),
                  SizedBox(width: 6),
                  Text("Add Allergy", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text("MEDICAL CATEGORIES", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.1,
            children: [
              _buildCategoryCard("Cardiology", Icons.favorite),
              _buildCategoryCard("Dentistry", Icons.medical_services),
              _buildCategoryCard("Ortho", Icons.accessibility_new),
              _buildCategoryCard("Dermatology", Icons.face),
              _buildCategoryCard("Ophthalmology", Icons.visibility),
              _buildCategoryCard("Internal Medicine", Icons.medical_services),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String title, IconData icon) {
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = title),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryHistory() {
    final conditions = controller.pastConditions[selectedCategory!] ?? [];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.blue.shade50,
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(Icons.favorite, color: Colors.white),
              ),
              title: Text("$selectedCategory History"),
              subtitle: const Text("Update your medical conditions & records"),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("PAST CONDITIONS", style: TextStyle(fontWeight: FontWeight.bold)),
              TextButton.icon(
                onPressed: _showAddConditionDialog,
                icon: const Icon(Icons.add),
                label: const Text("Add Condition"),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: conditions.isEmpty
                ? const Center(child: Text("No conditions added yet"))
                : ListView.builder(
                    itemCount: conditions.length,
                    itemBuilder: (context, index) {
                      final cond = conditions[index];
                      return Card(
                        child: ListTile(
                          title: Text(cond["condition"] ?? ""),
                          subtitle: Text(cond["notes"] ?? ""),
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Record Saved Successfully")),
                );
              },
              child: const Text("Save Record", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== Dialogs ====================
  void _showAddMedicationDialog() {
    String name = "", dose = "", frequency = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Medication"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: const InputDecoration(labelText: "Medication Name"), onChanged: (v) => name = v),
            TextField(decoration: const InputDecoration(labelText: "Dose"), onChanged: (v) => dose = v),
            TextField(decoration: const InputDecoration(labelText: "Frequency"), onChanged: (v) => frequency = v),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              if (name.isNotEmpty) {
                setState(() {
                  controller.addMedication(name, dose, frequency);
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showAddAllergyDialog() {
    String allergy = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Allergy"),
        content: TextField(
          decoration: const InputDecoration(labelText: "Allergy"),
          onChanged: (v) => allergy = v,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              if (allergy.isNotEmpty) {
                setState(() {
                  controller.addAllergy(allergy);
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showAddConditionDialog() {
    String condition = "", notes = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Past Condition"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "Condition"),
              onChanged: (v) => condition = v,
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Notes"),
              onChanged: (v) => notes = v,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              if (condition.isNotEmpty) {
                setState(() {
                  controller.addPastCondition(selectedCategory!, condition, notes);
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}