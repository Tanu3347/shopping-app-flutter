import 'package:flutter/material.dart';

class FinalScreen extends StatelessWidget {
  const FinalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DEAD END 🛑')),
      body: const Center(
        child: Text(
          'Demo Completed Successfully 🎉 \nYou’ve reached the end of this app preview.',
        ),
      ),
    );
  }
}
