import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/products_provider.dart';
import '../../core/theme/app_colors.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categories = Provider.of<ProductsProvider>(context).categories;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Categories", style: theme.textTheme.displayLarge),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemBuilder: (ctx, i) {

          // this to display the image of the first product in the category card
          final productsProvider = Provider.of<ProductsProvider>(
            context,
            listen: false,
          );
          final String categoryName = categories[i];
          final firstProductInCategory = productsProvider.items.firstWhere(
            (prod) => prod.category == categoryName,
            orElse: () => productsProvider.items[0],
          );

          return GestureDetector(
            onTap: () {
              Navigator.of(
                context,
              ).pushNamed('/CategoryProductsScreen', arguments: categories[i]);
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // أيقونة افتراضية لكل قسم (يمكن تخصيصها لاحقاً)
                  // CircleAvatar(
                  //   radius: 30,
                  //   backgroundColor: AppColors.primary.withOpacity(0.1),

                  //   // child: const Icon(
                  //   //   Icons.category_outlined,
                  //   //   color: AppColors.primary,
                  //   // ),
                  //   child: ClipRRect(
                  //     borderRadius: BorderRadius.circular(5),
                  //     child: Image.asset(categories[i], fit: BoxFit.cover),
                  //   ),
                  // ),

                  Container(
         height: 80, 
         width: 80,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(10),
           image: DecorationImage(
             image: NetworkImage(firstProductInCategory.imageUrl), 
             fit: BoxFit.cover,
           ),
         ),
       ),
                  const SizedBox(height: 12),
                  Text(categories[i], style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
