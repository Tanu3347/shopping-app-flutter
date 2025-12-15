import 'package:flutter/material.dart';
import 'package:shopping/emi_screen.dart';
import 'package:shopping/payment_screen.dart';
import 'package:shopping/wishlist_screen.dart';

List<Map<String, dynamic>> cart = [];
double calculateTotal() {
  double total = 0;
  for (var item in cart) {
    total += item['price'] * item['quantity'];
  }
  return total;
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() {
    return _CartScreenState();
  }
}

class _CartScreenState extends State<CartScreen> {
  // double _calculateTotal() {
  //   double total = 0;
  //   for (var item in cart) {
  //     total += item['price'] * item['quantity'];
  //   }
  //   return total;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart😊')),
      body: ListView.builder(
        itemCount: cart.length,
        itemBuilder: (context, index) {
          final item = cart[index];
          final productIndex = cart.indexOf(item);
          final isGrocery = item['category'] == 'Grocery';

          return Card(
            margin: const EdgeInsets.all(10),
            child: Dismissible(
              key: Key(item['name']),
              background: Container(
                color: const Color.fromARGB(255, 137, 13, 4),
                padding: const EdgeInsets.all(10),
                alignment: Alignment.centerRight,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              direction: DismissDirection.endToStart,
              onDismissed: (direction) {
                final removedItem = item;
                setState(() {
                  cart.removeWhere(
                    (element) => element['name'] == item['name'],
                  );
                });
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Product removed from your cart!'),
                    duration: const Duration(seconds: 4),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () {
                        setState(() {
                          cart.insert(productIndex, removedItem);
                        });
                      },
                    ),
                  ),
                );
              },
              child: ListTile(
                minTileHeight: 100,
                contentPadding: const EdgeInsets.all(10),
                leading: GestureDetector(
                  child: SizedBox(
                    height: 180,
                    width: 50,
                    child: Image.asset(item['image'], fit: BoxFit.cover),
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(item['image']),
                              Text(item['details']),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(item['name']),
                    Text('₹${item['price']}${isGrocery ? '/kg' : ''}'),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            setState(() {
                              if (item['quantity'] > 1) {
                                item['quantity'] -= 1;
                              }
                            });
                          },
                          icon: const Icon(Icons.remove),
                        ),
                        Text(
                          item['quantity'].toString(),
                          style: const TextStyle(fontSize: 15),
                        ),
                        IconButton(
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            setState(() {
                              item['quantity'] += 1;
                            });
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
                trailing: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 200),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        iconSize: 20,
                        padding: EdgeInsets.zero,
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
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: ₹${calculateTotal().toStringAsFixed(2)}'),
              ElevatedButton(
                onPressed: () {
                  final total = calculateTotal();

                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              title: const Text('Pay with EMI'),
                              enabled: total > 10000,
                              onTap:
                                  total > 10000
                                      ? () {
                                        Navigator.pop(context);
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) {
                                              return const EmiScreen();
                                            },
                                          ),
                                        );
                                      }
                                      : null,
                            ),
                            ListTile(
                              title: const Text('Pay without EMI'),
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return const PaymentScreen(
                                        disableCOD: false,
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: const Text('Buy Now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
