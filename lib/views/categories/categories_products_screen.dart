import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/products_provider.dart';
import '../home/widgets/product_item.dart';
import '../../core/theme/app_colors.dart';

class CategoriesProductsScreen extends StatelessWidget {
  const CategoriesProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryName = ModalRoute.of(context)!.settings.arguments as String;

    final productsProvider = Provider.of<ProductsProvider>(
      context,
      listen: false,
    );
    final categoryProducts = productsProvider.findByCategory(categoryName);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(categoryName),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: categoryProducts.isEmpty
          ? const Center(child: Text("No products found in this category."))
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: categoryProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemBuilder: (context, index) => ChangeNotifierProvider.value(
                value: categoryProducts[index],
                child: const ProductItem(),
              ),
            ),
    );
  }
}
