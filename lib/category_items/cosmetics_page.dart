import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/wishlist_screen.dart';

class CosmeticsPage extends StatefulWidget {
  const CosmeticsPage({super.key});

  @override
  State<CosmeticsPage> createState() {
    return _CosmeticsPageState();
  }
}

class _CosmeticsPageState extends State<CosmeticsPage> {
  final List<Map<String, dynamic>> cosmetics = [
    {
      'name': 'Sunscreen',
      'image': 'assets/cosmetics/cosmetic_1.png',
      'price': 449,
      'details': '150 ml',
      'quantity': 1,
    },
    {
      'name': 'Moisturizer',
      'image': 'assets/cosmetics/cosmetic_2.png',
      'price': 499,
      'details': '200 ml',
      'quantity': 1,
    },
    {
      'name': 'Lip-Balm',
      'image': 'assets/cosmetics/cosmetic_3.png',
      'price': 150,
      'details': '10 g',
      'quantity': 1,
    },
    {
      'name': 'Foundation',
      'image': 'assets/cosmetics/cosmetic_4.png',
      'price': 799,
      'details': '50 ml',
      'quantity': 1,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cosmetics')),
      body: ListView.builder(
        itemCount: cosmetics.length,
        itemBuilder: (context, index) {
          final item = cosmetics[index];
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
                      builder: (context) {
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
                        cart.contains(item)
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
