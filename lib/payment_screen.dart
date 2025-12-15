import 'package:flutter/material.dart';
import 'package:shopping/final_screen.dart';

class PaymentScreen extends StatefulWidget {
  final bool disableCOD;
  const PaymentScreen({super.key, required this.disableCOD});

  @override
  State<PaymentScreen> createState() {
    return _PaymentScreenState();
  }
}

class _PaymentScreenState extends State<PaymentScreen> {
  final List<Map<String, String>> paymentOptions = [
    {'name': 'UPI', 'image': 'assets/payment_options/upi.png'},
    {'name': 'Credit/Debit Card', 'image': 'assets/payment_options/card.png'},
    {'name': 'Netbanking', 'image': 'assets/payment_options/netbanking.png'},
    {'name': 'Wallet', 'image': 'assets/payment_options/wallet.png'},
    {'name': 'Cash on Delivery', 'image': 'assets/payment_options/cod.png'},
  ];
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Options')),
      body: ListView.builder(
        itemCount: paymentOptions.length,
        itemBuilder: (context, index) {
          final item = paymentOptions[index];
          final isSelected = index == selectedIndex;
          final isCOD = item['name'] == 'Cash on Delivery';
          final isDisabled = isCOD && widget.disableCOD;
          return GestureDetector(
            onTap:
                isDisabled
                    ? null
                    : () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
            child: Container(
              color: isSelected ? Colors.grey : Colors.transparent,
              child: ListTile(
                leading: Image.asset(
                  item['image']!,
                  fit: BoxFit.fill,
                  height: 50,
                  width: 50,
                ),
                title: Text(
                  item['name']!,
                  style: TextStyle(
                    color: isDisabled ? Colors.grey : Colors.black,
                  ),
                ),
                trailing: Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.check_circle_outline_outlined,
                  color: isDisabled ? Colors.grey : null,
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar:
          selectedIndex != null
              ? BottomAppBar(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(paymentOptions[selectedIndex!]['name']!),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return const FinalScreen();
                              },
                            ),
                          );
                        },
                        child: const Text('Proceed with Payment'),
                      ),
                    ],
                  ),
                ),
              )
              : null,
    );
  }
}
