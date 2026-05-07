// import 'package:ecommerce_app_ass/views/home/home_screen.dart';
import 'package:ecommerce_app_ass/views/cart/cart_screen.dart';
import 'package:ecommerce_app_ass/views/categories/categories_products_screen.dart';
import 'package:ecommerce_app_ass/views/categories/categories_screen.dart';
import 'package:ecommerce_app_ass/views/main_screen.dart';
import 'package:ecommerce_app_ass/views/product_details/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:ecommerce_app_ass/core/theme/app_theme.dart';
import 'package:ecommerce_app_ass/providers/cart_provider.dart';
import 'package:ecommerce_app_ass/providers/products_provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ProductsProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'UrShop',
        theme: AppTheme.lightTheme,
        home:  MainScreen(),
        routes:{
          '/product-detail': (context) => const ProductDetailScreen(),
          '/cart': (context) => const CartScreen(title: 'Your Cart'),
          '/categories': (context) => const CategoriesScreen(),
          '/CategoryProductsScreen': (context) =>const CategoriesProductsScreen(),
        },
      ),
    );
  }
}