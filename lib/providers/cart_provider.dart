import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../core/services/storage_service.dart';

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  CartProvider() {
    loadCart();
  }

  Map<String, CartItem> get items {
    return {..._items};
  }

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  Future<void> _saveToStorage() async {
    final data = _items.map((key, item) => MapEntry(key, item.toJson()));
    await StorageService.saveData('cart', data);
  }

  Future<void> loadCart() async {
    try {
      final data = await StorageService.loadData('cart');
      if (data != null) {
        final loadedItems = (data as Map<String, dynamic>).map((key, value) {
          return MapEntry(key, CartItem.fromJson(value));
        });
        _items = loadedItems;
        notifyListeners();
      }
    } catch (e) {
      print("Error loading cart: $e");
    }
  }

  void addItem(String productId, double price, String title, String imageUrl) {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingItem) => CartItem(
          id: existingItem.id,
          productId: existingItem.productId,
          title: existingItem.title,
          price: existingItem.price,
          quantity: existingItem.quantity + 1,
          imageUrl: existingItem.imageUrl,
        ),
      );
    } else {
      _items.putIfAbsent(
        productId,
        () => CartItem(
          id: DateTime.now().toString(),
          productId: productId,
          title: title,
          price: price,
          quantity: 1,
          imageUrl: imageUrl,
        ),
      );
    }
    notifyListeners();
    _saveToStorage();
  }

  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) {
      return;
    }
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingItem) => CartItem(
          id: existingItem.id,
          productId: existingItem.productId,
          title: existingItem.title,
          price: existingItem.price,
          quantity: existingItem.quantity - 1,
          imageUrl: existingItem.imageUrl,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
    _saveToStorage();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
    _saveToStorage();
  }

  void clearCart() {
    _items = {};
    notifyListeners();
    _saveToStorage();
  }
}
