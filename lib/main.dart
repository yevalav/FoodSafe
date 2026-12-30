import 'package:flutter/material.dart';

import 'screens/welcome_page.dart';

void main() {
  runApp(const FoodSafeApp());
}

class FoodSafeApp extends StatelessWidget {
  const FoodSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}
