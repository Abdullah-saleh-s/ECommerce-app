import 'dart:convert';
import 'package:ecommerce_app_ass/core/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductsProvider with ChangeNotifier {
  String _selectedCategory = 'All Products';

  List<Product> _items = [
    // Product(
    //   id: 'p1',
    //   title: 'Aura Headphones',
    //   description: 'proficianal headphonse with high voice quality',
    //   price: 145.0,
    //   imageUrl: 'images/moder-wireless.png',
    //   category: 'Electronics',
    // ),
    // Product(
    //   id: 'p2',
    //   title: 'Minimalist watch Leather',
    //   description: 'Smart watch to track your daily activation',
    //   price: 85.0,
    //   imageUrl: 'images/watch_leather.png',
    //   category: 'Accessories',
    // ),
    // Product(
    //   id: 'p3',
    //   title: 'Smart Fitness',
    //   description: 'Smart watch to track your daily activation',
    //   price: 129.9,
    //   imageUrl: 'images/moder-wireless.png',
    //   category: 'Electronics',
    // ),
    // Product(
    //   id: 'p4',
    //   title: 'Ceramic Coffee Set',
    //   description: 'Ceramic coffee set best for your guests',
    //   price: 45.50,
    //   imageUrl: 'images/coffee_set.png',
    //   category: 'Home',
    // ),
    // Product(
    //   id: 'p5',
    //   title: 'Air Max Pulse Cimson',
    //   description: 'Men\'s Road Running Shoes',
    //   price: 129.9,
    //   imageUrl: 'images/shoes.png',
    //   category: 'Shoes',
    // ),

    // Product(
    //   id: 'p6',
    //   title: 'Premium Cotton',
    //   description: 'High-Quality cotton hoodie, best for cold weather',
    //   price: 65.3,
    //   imageUrl: 'images/premium-cotton.png',
    //   category: 'Fashion',
    // ),

    // Product(
    //   id: 'p7',
    //   title: 'Nova Smart Watch',
    //   description: 'Smart watch to track your daily activation',
    //   price: 59,
    //   imageUrl: 'images/smart_watch.png',
    //   category: 'Electronics',
    // ),

    // Product(
    //   id: 'p8',
    //   title: 'Organic Skin Serum',
    //   description: '',
    //   price: 129.9,
    //   imageUrl: 'images/organic-skin-serum.png',
    //   category: 'Perfums',
    // ),

    //  Product(
    //   id: 'p9',
    //   title: 'Premium Leather Wallet',
    //   description: 'Tan Brown',
    //   price: 129.9,
    //   imageUrl: 'images/premium-wallet.png',
    //   category: 'Accessories',
    // ),

    // Product(
    //   id: 'p10',
    //   title: 'Running Shoes',
    //   description: 'Ultra-Comfort Mesh Running Shoes',
    //   price: 129.9,
    //   imageUrl: 'images/shoes.png',
    //   category: 'Shoes',
    // ),
  ];

  Future<void> fetchAndSetProducts() async {
    // final url = Uri.parse("https://dummyjson.com/products");
    final url = Uri.parse("https://api.allorigins.win/raw?url=https://dummyjson.com/products");
    try {
      // 1. Load favorites (always local)
      final List<dynamic>? storedIds = await StorageService.loadData("favorites");
      final favoriteIds = storedIds?.map((id) => id.toString()).toList() ?? [];

      try {
        // 2. Try fetching from internet
        final response = await http.get(url);
        // final List<dynamic> extractedData = jsonDecode(response.body);
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> extractedData = responseData['products'];
        final List<Product> loadedProducts = [];
        for (var prodData in extractedData) {
          loadedProducts.add(
            Product(
              id: prodData['id'].toString(),
              title: prodData['title'],
              description: prodData['description'],
              price: prodData['price'].toDouble(),
              imageUrl: prodData['thumbnail'],
              category: prodData['category'],
              isFavorite: favoriteIds.contains(prodData['id'].toString()),
            ),
          );
        }

        _items = loadedProducts;
        
        // 3. Cache the fetched products for offline use
        await StorageService.saveData("products", _items.map((p) => p.toJson()).toList());
        
      } catch (networkError) {
        print("Network error, trying to load cached products: $networkError");
        
        // 4. Load from cache if offline
        final cachedData = await StorageService.loadData("products");
        if (cachedData != null) {
          final List<Product> loadedProducts = [];
          for (var item in (cachedData as List<dynamic>)) {
            final product = Product.fromJson(item);
            // Re-sync favorite status with current favorites list
            product.isFavorite = favoriteIds.contains(product.id);
            loadedProducts.add(product);
          }
          _items = loadedProducts;
        } else {
          // If no cache and no internet, we might want to keep _items as it is or throw
          rethrow;
        }
      }

      notifyListeners();
    } catch (error) {
      print("Error in fetchAndSetProducts: $error");
      rethrow;
    }
  }

  String get selectedCategory => _selectedCategory;
  List<Product> get items {
    if (_selectedCategory == 'All Products') {
      return [..._items];
    }
    return _items.where((prod) => prod.category == _selectedCategory).toList();
  }

  void setCategory(String categoryName) {
    _selectedCategory = categoryName;
    notifyListeners();
  }
  // List<Product> get items {
  //   return [..._items];
  // }

  void toggleFavoriteStatus(String productId) async {
    final productIndex = _items.indexWhere((prod) => prod.id == productId);
    if (productIndex >= 0) {
      _items[productIndex].toggleFavoriteStatus();
      notifyListeners();

      final favoriteIds = _items
          .where((p) => p.isFavorite)
          .map((p) => p.id)
          .toList();
      await StorageService.saveData("favorites", favoriteIds);
    }
  }

  int get favoriteCount {
    return _items.where((product) => product.isFavorite).length;
  }

  List<Product> get favoriteItems {
    return _items.where((product) => product.isFavorite).toList();
  }

  List<String> get categories {
    return _items.map((prod) => prod.category).toSet().toList();
  }

  List<Product> findByCategory(String categoryName) {
    return _items.where((prod) => prod.category == categoryName).toList();
  }
}
