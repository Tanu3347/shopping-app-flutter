import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/category_items/accessories_page.dart';
import 'package:shopping/category_items/clothes_page.dart';
import 'package:shopping/category_items/cosmetics_page.dart';
import 'package:shopping/category_items/electronics_page.dart';
import 'package:shopping/category_items/grocery_page.dart';
import 'package:shopping/category_tile.dart';
import 'package:shopping/wishlist_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Padding(
        padding: const EdgeInsets.only(top: kToolbarHeight),
        child: Drawer(
          shadowColor: Colors.white,
          width: 200,
          backgroundColor: const Color.fromARGB(255, 46, 23, 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.favorite_outline_rounded,
                  color: Colors.white,
                ),
                title: const Text(
                  'Wishlist',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WishlistScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.shopping_cart_rounded,
                  color: Colors.white,
                ),
                title: const Text(
                  'Cart',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        title: const Text('Category'),
        backgroundColor: const Color.fromARGB(255, 46, 32, 27),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color.fromARGB(255, 125, 101, 92),

      body: GridView.count(
        padding: const EdgeInsets.only(top: 30),
        crossAxisCount: 2,
        children: [
          CategoryTile(
            imagePath: 'assets/category_image/clothes.png',
            label: 'Clothes',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ClothesPage()),
              );
            },
          ),
          CategoryTile(
            imagePath: 'assets/category_image/accessory.png',
            label: 'Accessories',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const AccessoriesPage();
                  },
                ),
              );
            },
          ),
          CategoryTile(
            imagePath: 'assets/category_image/cosmetics.png',
            label: 'Cosmetics',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CosmeticsPage()),
              );
            },
          ),
          CategoryTile(
            imagePath: 'assets/category_image/electronics.png',
            label: 'Electronics',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ElectronicsPage(),
                ),
              );
            },
          ),
          CategoryTile(
            imagePath: 'assets/category_image/grocery.png',
            label: 'Grocery',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const GroceryPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
