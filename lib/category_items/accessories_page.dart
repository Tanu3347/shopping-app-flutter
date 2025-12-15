import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/wishlist_screen.dart';

class AccessoriesPage extends StatefulWidget {
  const AccessoriesPage({super.key});

  @override
  State<AccessoriesPage> createState() {
    return _AccessoriesPageState();
  }
}

class _AccessoriesPageState extends State<AccessoriesPage> {
  final List<Map<String, dynamic>> accessories = [
    {
      'name': 'Matching Set',
      'image': 'assets/accessories/accessory_1.png',
      'price': 100,
      'details': 'Gold-Pleated',
      'quantity': 1,
    },
    {
      'name': 'Pendants Combo',
      'image': 'assets/accessories/accessory_2.png',
      'price': 200,
      'details': 'Silver-Pleated',
      'quantity': 1,
    },
    {
      'name': 'Hairclips Combo',
      'image': 'assets/accessories/accessory_3.png',
      'price': 80,
      'details': 'Gold-Pleated',
      'quantity': 1,
    },
    {
      'name': 'Earrings Combo',
      'image': 'assets/accessories/accessory_4.png',
      'price': 150,
      'details': 'Oxidised',
      'quantity': 1,
    },
  ];
  // Set<Map<String, String>> wishlist = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accessories')),
      body: ListView.builder(
        itemCount: accessories.length,
        itemBuilder: (context, index) {
          final item = accessories[index];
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
                      builder: (BuildContext context) {
                        return Dialog(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(item['image']!),
                              Text(item['details']!),
                            ],
                          ),
                        );
                      },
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
                            : const Icon(Icons.favorite_outline_rounded),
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
