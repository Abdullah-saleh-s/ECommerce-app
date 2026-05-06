import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductsProvider with ChangeNotifier {
  final List<Product> _items = [
    Product(
      id: 'p1',
      title: 'Aura Headphones',
      description: 'proficianal headphonse with high voice quality',
      price: 145.0,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
    Product(
      id: 'p2',
      title: 'Nova Smart Watch',
      description: 'Smart watch to track your daily activation',
      price: 129.9,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
    Product(
      id: 'p2',
      title: 'Nova Smart Watch',
      description: 'Smart watch to track your daily activation',
      price: 129.9,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
    Product(
      id: 'p2',
      title: 'Nova Smart Watch',
      description: 'Smart watch to track your daily activation',
      price: 129.9,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
    Product(
      id: 'p2',
      title: 'Nova Smart Watch',
      description: 'Smart watch to track your daily activation',
      price: 129.9,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
    Product(
      id: 'p2',
      title: 'Nova Smart Watch',
      description: 'Smart watch to track your daily activation',
      price: 129.9,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
    Product(
      id: 'p2',
      title: 'Nova Smart Watch',
      description: 'Smart watch to track your daily activation',
      price: 129.9,
      imageUrl: 'images/moder-wireless.png',
      category: 'Electronics',
    ),
  ];

  List<Product> get items {
    return [..._items];
  }

  void toggleFavoriteStatus(String productId) {
    final productIndex = _items.indexWhere((prod) => prod.id == productId);
    if (productIndex >= 0) {
      _items[productIndex].isFavorite = !_items[productIndex].isFavorite;
      notifyListeners();
    }
  }

  int get favoriteCount {
    return _items.where((product) => product.isFavorite).length;
  } 
}
