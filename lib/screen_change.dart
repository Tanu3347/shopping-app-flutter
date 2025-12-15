import 'package:flutter/material.dart';
import 'package:shopping/category_screen.dart';
import 'package:shopping/start_screen.dart';

class ScreenChange extends StatefulWidget {
  const ScreenChange({super.key});

  @override
  State<ScreenChange> createState() {
    return _ScreenChangeState();
  }
}

class _ScreenChangeState extends State<ScreenChange> {
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'product-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(tostartShopping: switchScreen);
    if (activeScreen == 'product-screen') {
      screenWidget = const CategoryScreen();
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 97, 57, 42),
                Color.fromARGB(255, 59, 36, 27),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(child: screenWidget),
        ),
      ),
    );
  }
}
