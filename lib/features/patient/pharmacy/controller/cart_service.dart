import 'package:flutter/material.dart';

/// Global singleton cart – keeps data alive across screens.
class CartService extends ChangeNotifier {
  CartService._();
  static final CartService instance = CartService._();

  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, i) => sum + (i['quantity'] as int));

  double get subtotal => _items.fold(
      0.0,
      (sum, i) =>
          sum +
          (double.tryParse(
                  (i['price'] as String).replaceAll(RegExp(r'[^0-9.]'), '')) ??
              0) *
              (i['quantity'] as int));

  double get shipping => _items.isEmpty ? 0 : 5.99;

  double get total => subtotal + shipping;

  /// Adds a product or increments its quantity if already in cart.
  void addProduct(Map<String, dynamic> product) {
    final idx = _items.indexWhere((i) => i['name'] == product['name']);
    if (idx != -1) {
      _items[idx]['quantity'] = (_items[idx]['quantity'] as int) + 1;
    } else {
      _items.add({
        'name': product['name'],
        'subtitle': product['subtitle'] ?? '',
        'price': product['price'],
        'image': product['imageUrl'] ?? product['image'] ?? '',
        'quantity': 1,
      });
    }
    notifyListeners();
  }

  void increaseQuantity(int index) {
    _items[index]['quantity'] = (_items[index]['quantity'] as int) + 1;
    notifyListeners();
  }

  void decreaseQuantity(int index) {
    if ((_items[index]['quantity'] as int) > 1) {
      _items[index]['quantity'] = (_items[index]['quantity'] as int) - 1;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
