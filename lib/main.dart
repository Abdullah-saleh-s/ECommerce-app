import 'package:ecommerce_app_ass/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UrShop',
      theme: AppTheme.lightTheme,
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
