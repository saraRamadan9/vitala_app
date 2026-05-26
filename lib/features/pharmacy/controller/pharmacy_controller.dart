import 'package:flutter/material.dart';

class Pharmacycontroller extends ChangeNotifier {
  final TextEditingController searchController = TextEditingController();
  
  String _searchQuery = '';
  bool _isLoading = false;
  
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  
  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
    debugPrint('Searching for: $query');
  }
  
  void clearSearch() {
    _searchQuery = '';
    searchController.clear();
    notifyListeners();
  }
  
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
  
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}