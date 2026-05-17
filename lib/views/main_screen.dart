import 'package:ecommerce_app_ass/views/cart/cart_screen.dart';
import 'package:ecommerce_app_ass/views/categories/categories_screen.dart';
import 'package:ecommerce_app_ass/views/favorites/favorites_screen.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'home/home_screen.dart';
import '../providers/cart_provider.dart';
import '../providers/products_provider.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const CartScreen(title:'Your Cart'),
    const FavoritesScreen(),
    const CategoriesScreen(),
    const Center(child: Text("Profile Screen")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),

        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.surface,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Consumer<CartProvider>(
                builder: (context, cart, ch) => _buildBadgeIcon(
                  Icons.shopping_cart_outlined,
                  cart.itemCount.toString(),
                ),
              ),
              activeIcon: Consumer<CartProvider>(
                builder: (ctx, cart, ch) => _buildBadgeIcon(
                  Icons.shopping_cart,
                  cart.itemCount.toString(),
                ),
              ),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Consumer<ProductsProvider>(
                builder: (context, products, ch) => _buildBadgeIcon(
                  Icons.favorite_outline,
                  products.favoriteCount.toString(),
                ),
              ),
              activeIcon: Consumer<ProductsProvider>(
                builder: (ctx, products, ch) => _buildBadgeIcon(
                  Icons.favorite, 
                  products.favoriteCount.toString(),
                ),
              ),
              label: 'Favorites',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined),
              activeIcon: Icon(Icons.grid_view_rounded),
              label: 'Categories',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadgeIcon(IconData icon, String count) {
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon),
        if(count != '0')
        Positioned(
          right: -5,
          top: -5,
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: AppColors.error,
              shape: BoxShape.circle,
            ),
            constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
            child: Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
