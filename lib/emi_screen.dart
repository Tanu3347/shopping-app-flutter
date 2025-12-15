import 'package:flutter/material.dart';
import 'package:shopping/cart_screen.dart';
import 'package:shopping/payment_screen.dart';

class EmiScreen extends StatefulWidget {
  const EmiScreen({super.key});

  @override
  State<EmiScreen> createState() {
    return _EmiScreenState();
  }
}

class _EmiScreenState extends State<EmiScreen> {
  final List<Map<String, int>> emiOptions = [
    {'duration': 3},
    {'duration': 6},
    {'duration': 9},
    {'duration': 12},
  ];
  int? selectedIndex;
  double totalAmount = calculateTotal();
  String getEmi() {
    if (selectedIndex == null) return '';
    final months = emiOptions[selectedIndex!]['duration']!;
    final perMonth = totalAmount / months;

    return '₹${perMonth.toStringAsFixed(2)}/month';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('No Cost EMI Options')),
      body: ListView.builder(
        itemCount: emiOptions.length,
        itemBuilder: (context, index) {
          final option = emiOptions[index];
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              color: isSelected ? Colors.grey : Colors.transparent,
              child: ListTile(
                title: Text('${option['duration']} Months'),
                trailing:
                    isSelected
                        ? const Icon(Icons.check_circle_rounded)
                        : const Icon(Icons.check_circle_outline_rounded),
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
                      Text(getEmi()),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return const PaymentScreen(disableCOD: true);
                              },
                            ),
                          );
                        },
                        child: const Text('Continue'),
                      ),
                    ],
                  ),
                ),
              )
              : null,
    );
  }
}
