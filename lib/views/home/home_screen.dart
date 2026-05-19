import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/products_provider.dart';
import '../../providers/cart_provider.dart';
import './widgets/product_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future _productsFuture;

  Future _refreshProducts() {
    setState(() {
      _productsFuture = Provider.of<ProductsProvider>(context, listen: false).fetchAndSetProducts();
    });
    return _productsFuture;
  }

  @override
  void initState() {
    super.initState();
    _productsFuture = Provider.of<ProductsProvider>(context, listen: false).fetchAndSetProducts();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FutureBuilder(
          future: _productsFuture,
          builder: (ctx, dataSnapshot) {
            // loading
            if (dataSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } 
            
            // error
            if (dataSnapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.warning_amber_rounded, size:100, color:AppColors.error ),
                    const SizedBox(height: 10),
                    const Text(
                      "An error occurred while fetching data.\nPlease check your internet connection.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                      child: ElevatedButton.icon(
                        
                        onPressed: _refreshProducts,
                        icon: const Icon(Icons.refresh),
                        label: const Text("Retry Again"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            
            // success
            return Consumer<ProductsProvider>(
              builder: (context, productsData, child) {
                final products = productsData.items;
                return CustomScrollView(
                  slivers: [
                    _buildAppBar(context), 
                    
                    // Welcome Text
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Find Your Need", style: theme.textTheme.displayLarge),
                            Text("Discover latest trends in UrShop", style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),

                    // Search Bar
                    _buildSearchBar(),

                    // Categories section
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Categories", style: theme.textTheme.displayLarge?.copyWith(fontSize: 18)),
                            TextButton(
                              onPressed: () => Navigator.of(context).pushNamed('/categories'),
                              child: const Text("See All", style: TextStyle(color: AppColors.primary)),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Dynamic Categories List
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 45,
                        child: _buildCategoriesList(productsData),
                      ),
                    ),

                    // Featured Items Title
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text("Featured Items", style: theme.textTheme.displayLarge?.copyWith(fontSize: 18)),
                      ),
                    ),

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
                );
              },
            );
          },
        ),
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.background,
      floating: true,
      elevation: 0,
      leadingWidth: 70,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20, bottom: 5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset("images/logop.png", fit: BoxFit.cover),
        ),
      ),
      actions: [
        Consumer<CartProvider>(
          builder: (context, cart, child) => Stack(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pushNamed('/cart'),
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 28),
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                    child: Text('${cart.itemCount}', style: const TextStyle(color: Colors.white, fontSize: 10)),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 15),
        const CircleAvatar(radius: 18, backgroundImage: NetworkImage('https://via.placeholder.com/150')),
        const SizedBox(width: 20),
      ],
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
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
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(15)),
              child: const Icon(Icons.tune, color: AppColors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesList(ProductsProvider productsData) {
    final categories = ["All Products", ...productsData.categories];

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 20),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final catName = categories[index];
        final isActive = productsData.selectedCategory == catName;
        return GestureDetector(
          onTap: () => productsData.setCategory(catName),
          child: _buildCategoryItem(catName, isActive),
        );
      },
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
