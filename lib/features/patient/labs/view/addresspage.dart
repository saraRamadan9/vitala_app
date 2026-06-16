import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:vitala_app/features/patient/labs/controller/address_controller.dart';
import 'package:vitala_app/features/patient/payment/controller/payment_controller.dart';
import 'package:vitala_app/features/patient/payment/view/payment_view.dart';
import 'price_parser.dart';

class AddressPage extends StatefulWidget {
  final DateTime selectedDate;
  final String selectedTime;
  // Price of the booked test, e.g. "250 EGP", forwarded from BookingPage.
  final String price;

  const AddressPage({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    this.price = "0 EGP",
  });

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  late final AddressController controller;
  final MapController mapController = MapController();

  @override
  void initState() {
    super.initState();
    controller = AddressController();
    controller.mapController = mapController;
    controller.onUpdate = () => setState(() {});

    Future.delayed(const Duration(milliseconds: 500), () {
      controller.getCurrentLocation();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Home Visit", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Enter Address", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Dropdown المحافظات
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade200)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: controller.selectedGovernorate,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down),
                  items: controller.governorates.map((gov) {
                    return DropdownMenuItem<String>(value: gov['name'] as String, child: Text(gov['name']));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) controller.selectGovernorate(value);
                  },
                ),
              ),
            ),

            const SizedBox(height: 15),

            // العنوان
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade200)),
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: Color(0xFF1E3A8A)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(controller.selectedAddress, style: const TextStyle(fontSize: 15))),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // الخريطة
            SizedBox(
              height: 360,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    FlutterMap(
                      mapController: mapController,
                      options: MapOptions(initialCenter: controller.selectedPosition, initialZoom: 13, onTap: (_, point) => controller.onMapTap(point)),
                      children: [
                        TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.vitala_app'),
                        MarkerLayer(markers: controller.markers.toList()),
                      ],
                    ),
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: FloatingActionButton(
                        backgroundColor: Colors.white,
                        elevation: 5,
                        onPressed: () => controller.centerToSelectedLocation(),
                        child: const Icon(Icons.my_location, color: Color(0xFF1E3A8A), size: 28),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
            const Text("Select Time Slot", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _buildTimeSlot("08:00 AM - 10:00 AM"),
            _buildTimeSlot("10:00 AM - 12:00 PM"),
            _buildTimeSlot("04:00 PM - 06:00 PM"),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E3A8A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: () {
  if (controller.selectedAddress.contains("اختر موقعك")) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("يرجى تحديد الموقع")),
    );
    return;
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PaymentPage(
        selectedDate: widget.selectedDate,
        selectedTime: controller.selectedSlot,
        selectedAddress: controller.selectedAddress,
        type: OrderType.lab,
        amount: parsePriceString(widget.price),
      ),
    ),
  );
},
                child: const Text("Next", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSlot(String time) {
    bool isSelected = controller.selectedSlot == time;
    return GestureDetector(
      onTap: () => controller.selectTimeSlot(time),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? const Color(0xFF1E3A8A) : Colors.grey.shade200, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(time, style: TextStyle(color: isSelected ? const Color(0xFF1E3A8A) : Colors.black87, fontWeight: FontWeight.bold)),
            if (isSelected) const Icon(Icons.check_circle, color: Color(0xFF1E3A8A)),
          ],
        ),
      ),
    );
  }
}