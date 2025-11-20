import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  String get formattedTotalAmount => '\$${totalAmount.toStringAsFixed(2)}';

  void addToCart(Product product, {String size = 'M', String color = 'Default'}) {
    final existingIndex = _items.indexWhere(
      (item) => 
        item.product.id == product.id && 
        item.size == size && 
        item.color == color
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(
        product: product,
        size: size,
        color: color,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(int productId, {String size = 'M', String color = 'Default'}) {
    _items.removeWhere(
      (item) => 
        item.product.id == productId && 
        item.size == size && 
        item.color == color
    );
    notifyListeners();
  }

  void updateQuantity(int productId, int newQuantity, {String size = 'M', String color = 'Default'}) {
    final index = _items.indexWhere(
      (item) => 
        item.product.id == productId && 
        item.size == size && 
        item.color == color
    );

    if (index >= 0) {
      if (newQuantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = newQuantity;
      }
      notifyListeners();
    }
  }

  bool isInCart(int productId) {
    return _items.any((item) => item.product.id == productId);
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
