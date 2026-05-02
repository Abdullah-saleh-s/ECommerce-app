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
        // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}
