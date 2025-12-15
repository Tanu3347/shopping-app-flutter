import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/wishlist_screen.dart';

class ElectronicsPage extends StatefulWidget {
  const ElectronicsPage({super.key});

  @override
  State<ElectronicsPage> createState() {
    return _ElectronicsPageState();
  }
}

class _ElectronicsPageState extends State<ElectronicsPage> {
  final List<Map<String, dynamic>> electronics = [
    {
      'name': 'Samsung Phone',
      'image': 'assets/electronics/electronic_1.png',
      'price': 60000,
      'details': '1 year warranty',
      'quantity': 1,
    },
    {
      'name': 'Boat Earbuds',
      'image': 'assets/electronics/electronic_2.png',
      'price': 899,
      'details': '6 months warranty',
      'quantity': 1,
    },
    {
      'name': 'Macbook Pro',
      'image': 'assets/electronics/electronic_3.png',
      'price': 169999,
      'details': '1 year warranty',
      'quantity': 1,
    },
    {
      'name': 'Lenovo Tab',
      'image': 'assets/electronics/electronic_4.png',
      'price': 18998,
      'details': '6 months warranty',
      'quantity': 1,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Electronics')),
      body: ListView.builder(
        itemCount: electronics.length,
        itemBuilder: (context, index) {
          final item = electronics[index];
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
                children: [Text(item['name']!), Text('₹${item['price']!}')],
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
