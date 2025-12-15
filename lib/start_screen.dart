import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key, required this.tostartShopping});

  final void Function() tostartShopping;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/logo_image/shopping-cart.png',
          height: 200,
          width: 200,
        ),
        const SizedBox(height: 12),
        const Text(
          "Welcome to Online Shopping Mart🙏🏻",
          style: TextStyle(color: Colors.white),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: tostartShopping,
          child: const Text(
            'Start Shopping',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
