import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/wishlist_screen.dart';

class ClothesPage extends StatefulWidget {
  const ClothesPage({super.key});

  @override
  State<ClothesPage> createState() {
    return _ClothesPageState();
  }
}

class _ClothesPageState extends State<ClothesPage> {
  final List<Map<String, dynamic>> clothes = [
    {
      'name': 'T-Shirt',
      'image': 'assets/clothes/cloth_1.png',
      'price': 600,
      'details': 'Men Cotton T-shirt',
      'quantity': 1,
      // 'imageCount':3
    },
    {
      'name': 'Skirt',
      'image': 'assets/clothes/cloth_2.png',
      'price': 800,
      'details': 'Women Denim Skirt',
      'quantity': 1,
    },
    {
      'name': 'Shirt',
      'image': 'assets/clothes/cloth_3.png',
      'price': 800,
      'details': 'Unisex Cotton Shirt',
      'quantity': 1,
    },
    {
      'name': 'Pants',
      'image': 'assets/clothes/cloth_4.png',
      'price': 1000,
      'details': 'Women Cotton Pants',
      'quantity': 1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clothes')),
      body: ListView.builder(
        itemCount: clothes.length,
        itemBuilder: (context, index) {
          final item = clothes[index];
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
                              Text(
                                item['details']!,
                                style: const TextStyle(fontSize: 16),
                              ),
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
