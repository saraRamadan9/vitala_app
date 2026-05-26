import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart' as latlng;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlng;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class AddressController {
  latlng.LatLng selectedPosition = const latlng.LatLng(30.0444, 31.2357); 
  String selectedAddress = "اختر موقعك داخل المحافظة";
  String selectedSlot = "10:00 AM - 12:00 PM";
  String selectedGovernorate = "القاهرة";

  final Set<latlng.Marker> markers = {};

  VoidCallback? onUpdate;
  MapController? mapController;

  final List<Map<String, dynamic>> governorates = [
    {"name": "القاهرة", "lat": 30.0444, "lng": 31.2357},
    {"name": "الجيزة", "lat": 29.9792, "lng": 31.1342},
    {"name": "الإسكندرية", "lat": 31.2001, "lng": 29.9187},
    {"name": "الإسماعيلية", "lat": 30.6047, "lng": 32.2728},
    {"name": "الشرقية", "lat": 30.5875, "lng": 31.5080},
    {"name": "الدقهلية", "lat": 31.0375, "lng": 31.3807},
    {"name": "البحيرة", "lat": 30.8481, "lng": 30.3436},
    {"name": "الغربية", "lat": 30.8750, "lng": 31.0000},
    {"name": "المنوفية", "lat": 30.5972, "lng": 31.0000},
    {"name": "كفر الشيخ", "lat": 31.1110, "lng": 30.9390},
    {"name": "دمياط", "lat": 31.4175, "lng": 31.8144},
    {"name": "بورسعيد", "lat": 31.2565, "lng": 32.2841},
    {"name": "سيناء الجنوبية", "lat": 28.2336, "lng": 34.2714},
    {"name": "سيناء الشمالية", "lat": 30.6085, "lng": 33.4378},
    {"name": "قنا", "lat": 26.1550, "lng": 32.7167},
    {"name": "أسوان", "lat": 24.0889, "lng": 32.8998},
    {"name": "الأقصر", "lat": 25.6872, "lng": 32.6396},
    {"name": "سوهاج", "lat": 26.5499, "lng": 31.7000},
    {"name": "أسيوط", "lat": 27.1783, "lng": 31.1859},
    {"name": "المنيا", "lat": 28.1194, "lng": 30.7433},
    {"name": "بني سويف", "lat": 29.0661, "lng": 31.0994},
    {"name": "الفيوم", "lat": 29.3099, "lng": 30.8414},
    {"name": "مطروح", "lat": 31.3529, "lng": 27.2373},
    {"name": "الوادي الجديد", "lat": 25.5195, "lng": 30.7101},
    {"name": "البحر الأحمر", "lat": 27.2578, "lng": 33.8116},
  ];

  Future<void> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) return;

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

      selectedPosition = latlng.LatLng(position.latitude, position.longitude);
      _moveMapToPosition(selectedPosition);
      await _updateAddress();
      _addMarker();
      onUpdate?.call();
    } catch (e) {
      print("Error: $e");
    }
  }

  void _moveMapToPosition(latlng.LatLng position) {
    mapController?.move(position, 14.5);
  }

  Future<void> _updateAddress() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        selectedPosition.latitude, selectedPosition.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark p = placemarks.first;
        selectedAddress = "${p.street ?? ''}, ${p.locality ?? ''}, ${p.subAdministrativeArea ?? ''}";
      }
    } catch (e) {
      selectedAddress = "تم تحديد الموقع بنجاح";
    }
    onUpdate?.call();
  }

  void _addMarker() {
    markers.clear();
    markers.add(
      latlng.Marker(
        point: selectedPosition,
        child: const Icon(Icons.location_pin, color: Colors.red, size: 50),
      ),
    );
    onUpdate?.call();
  }

  void onMapTap(latlng.LatLng position) {
    selectedPosition = position;
    _addMarker();
    _updateAddress();
  }

  void selectGovernorate(String governorate) {
    selectedGovernorate = governorate;
    
    final gov = governorates.firstWhere((g) => g['name'] == governorate);
    selectedPosition = latlng.LatLng(gov['lat'], gov['lng']);
    selectedAddress = "اختر موقعك داخل ${governorate}"; 
    
    _moveMapToPosition(selectedPosition);
    _addMarker();
    onUpdate?.call();
  }

  void selectTimeSlot(String slot) {
    selectedSlot = slot;
    onUpdate?.call();
  }

  void centerToSelectedLocation() {
    _moveMapToPosition(selectedPosition);
  }
}