import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/wishlist_screen.dart';

class GroceryPage extends StatefulWidget {
  const GroceryPage({super.key});

  @override
  State<GroceryPage> createState() {
    return _GroceryPageState();
  }
}

class _GroceryPageState extends State<GroceryPage> {
  final List<Map<String, dynamic>> grocery = [
    {
      'name': 'Tomato',
      'image': 'assets/groceries/grocery_1.png',
      'price': 60,
      'details': 'Farm Fresh',
      'quantity': 1,
      'category': 'Grocery',
    },
    {
      'name': 'Guava',
      'image': 'assets/groceries/grocery_2.png',
      'price': 200,
      'details': 'Imported Thai Guava',
      'quantity': 1,
      'category': 'Grocery',
    },
    {
      'name': 'Potato',
      'image': 'assets/groceries/grocery_3.png',
      'price': 25,
      'details': 'Farm Fresh',
      'quantity': 1,
      'category': 'Grocery',
    },
    {
      'name': 'Okra',
      'image': 'assets/groceries/grocery_4.png',
      'price': 56,
      'details': 'Imported Germany Okra',
      'quantity': 1,
      'category': 'Grocery',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grocery')),
      body: ListView.builder(
        itemCount: grocery.length,
        itemBuilder: (context, index) {
          final item = grocery[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: GestureDetector(
                child: SizedBox(
                  height: 60,
                  width: 60,
                  child: Image.asset(item['image']!, fit: BoxFit.cover),
                ),
                onTap:
                    () => showDialog(
                      context: context,
                      builder:
                          (context) => Dialog(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(item['image']!),
                                Text(item['details']!),
                              ],
                            ),
                          ),
                    ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [Text(item['name']!), Text('₹${item['price']!}/kg')],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (wishlist.any(
                          (element) => element['name'] == item['name'],
                        )) {
                          wishlist.removeWhere(
                            (element) => element['name'] == item['name'],
                          );
                        } else {
                          wishlist.add(item);
                        }
                      });
                    },
                    icon:
                        wishlist.any(
                              (element) => element['name'] == item['name'],
                            )
                            ? const Icon(
                              Icons.favorite_sharp,
                              color: Color.fromARGB(255, 147, 13, 3),
                            )
                            : const Icon(Icons.favorite_border_rounded),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (cart.any(
                          (element) => element['name'] == item['name'],
                        )) {
                          cart.removeWhere(
                            (element) => element['name'] == item['name'],
                          );
                        } else {
                          cart.add(item);
                        }
                      });
                    },
                    icon:
                        cart.any((element) => element['name'] == item['name'])
                            ? const Icon(Icons.shopping_cart_sharp)
                            : const Icon(Icons.shopping_cart_outlined),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
