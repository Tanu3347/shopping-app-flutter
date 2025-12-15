import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';

Set<Map<String, dynamic>> wishlist = {};

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() {
    return _WishlistScreenState();
  }
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Wishlist😊')),
      body: ListView.builder(
        itemCount: wishlist.length,
        itemBuilder: (context, index) {
          final wishlistList = wishlist.toList();
          final item = wishlistList[index];
          final productIndex = wishlistList.indexOf(item);
          return Card(
            margin: const EdgeInsets.all(10),
            child: Dismissible(
              background: Container(
                color: const Color.fromARGB(255, 137, 13, 4),
                padding: const EdgeInsets.all(10),
                alignment: Alignment.centerRight,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              key: Key(item['name']!),
              direction: DismissDirection.endToStart,
              onDismissed: (direction) {
                final removedItem = item;
                setState(() {
                  wishlist.removeWhere(
                    (element) => element['name'] == item['name'],
                  );
                });
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Product removed from your wishlist!'),
                    duration: const Duration(seconds: 4),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () {
                        setState(() {
                          final tempList = wishlist.toList();
                          tempList.insert(productIndex, removedItem);
                          wishlist = tempList.toSet();
                        });
                      },
                    ),
                  ),
                );
              },
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: GestureDetector(
                  child: SizedBox(
                    height: 60,
                    width: 60,
                    child: Image.asset(item['image']!, fit: BoxFit.cover),
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Dialog(child: Image.asset(item['image']!)),
                            Text(item['details']!),
                          ],
                        );
                      },
                    );
                  },
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text(item['name']!), Text('₹${item['price']!}')],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (wishlist.contains(item)) {
                            wishlist.removeWhere(
                              (element) => element['name'] == item['name'],
                            );
                          } else {
                            wishlist.add(item);
                          }
                        });
                      },
                      icon:
                          wishlist.contains(item)
                              ? const Icon(
                                Icons.favorite_sharp,
                                color: Color.fromARGB(255, 147, 13, 3),
                              )
                              : const Icon(Icons.favorite_outline_rounded),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (cart.contains(item)) {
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
            ),
          );
        },
      ),
    );
  }
}
