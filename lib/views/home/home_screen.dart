import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/products_provider.dart';
import '../../providers/cart_provider.dart';
import './widgets/product_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final productsData = Provider.of<ProductsProvider>(context);
    final products = productsData.items;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: AppColors.background,
              floating: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              leadingWidth: 70,
              leading: Padding(
                padding: const EdgeInsets.only(left: 20, bottom:5),
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset("images/logop.png", fit: BoxFit.cover),
                  ),
                ),
              ),

              // title: Text(title, style: theme.textTheme.displayLarge),
              actions: [
                Consumer<CartProvider>(
                  builder: (context, cart, child) => Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pushNamed('/cart', arguments: cart);
                        },
                        icon: Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.black,
                          size: 28,
                        ),
                      ),
                      if (cart.itemCount > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${cart.itemCount}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(
                    'https://via.placeholder.com/150',
                  ),
                ),
                const SizedBox(width: 20),
              ],
            ),

            // Wellcome Text
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Find Your Need",
                          style: theme.textTheme.displayLarge,
                        ),
                        Text(
                          "Discover latest trends in UrShop",
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Spacer(),
                    // const CircleAvatar(
                    //   backgroundImage: AssetImage('images/moder-wireless.png'),
                    // ),
                  ],
                ),
              ),
            ),

            // search
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search products...',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: AppColors.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.tune,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // categories section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Categories",
                      style: theme.textTheme.displayLarge?.copyWith(
                        fontSize: 18,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/categories');
                      },
                      child: const Text(
                        "See All",
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 45,
                child: Consumer<ProductsProvider>(
                  builder: (context, productsData, child) {
                    final categories = [
                      "All Products",
                      "Electronics",
                      // "Fashion",
                      // "Home",
                      // "Shoes",
                      // "Accessories",
                      // "Perfums"
                    ];

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.only(left: 20),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final catName = categories[index];
                        final isActive =
                            productsData.selectedCategory == catName;
                        return GestureDetector(
                          onTap: () {
                            productsData.setCategory(catName);
                          },
                          child: _buildCategoryItem(catName, isActive),
                        );
                      },
                    );
                  },
                ),
              ),
            ),

            // flash sale banner
            // will be added later

            // featured items
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Featured Items",
                      style: theme.textTheme.displayLarge?.copyWith(
                        fontSize: 18,
                      ),
                    ),
                    Row(
                      children: [
                        // _buildFilterPill("Popular", true),
                        const SizedBox(width: 5),
                        _buildFilterPill("Newest", true),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Products grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => ChangeNotifierProvider.value(
                    value: products[i],
                    child: const ProductItem(),
                  ),
                  childCount: products.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCategoryItem(String title, bool isActive) {
  return Container(
    margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    decoration: BoxDecoration(
      color: isActive ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(25),
      border: isActive ? null : Border.all(color: Colors.grey.shade200),
    ),
    child: Center(
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : AppColors.textSecondary,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    ),
  );
}

Widget _buildFilterPill(String title, bool isActive) {
  return Container(
    // margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    decoration: BoxDecoration(
      color: isActive ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(25),
      border: isActive ? null : Border.all(color: Colors.grey.shade200),
    ),
    child: Center(
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : AppColors.textSecondary,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    ),
  );
}
