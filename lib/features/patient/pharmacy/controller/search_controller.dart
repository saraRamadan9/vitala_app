import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/product_catalog.dart';

class PharmacySearchController extends ChangeNotifier {
  final TextEditingController textController = TextEditingController();

  String _query = '';
  bool _isSearching = false;

  String get query => _query;
  bool get isSearching => _isSearching;

  List<Map<String, dynamic>> _results = [];
  List<Map<String, dynamic>> get results => _results;

  void search(String query) {
    _query = query.trim();
    _isSearching = _query.isNotEmpty;
    _results = ProductCatalog.search(_query);
    notifyListeners();
  }

  void clear() {
    _query = '';
    _isSearching = false;
    _results = [];
    textController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }
}
