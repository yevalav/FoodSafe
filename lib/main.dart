import 'package:flutter/material.dart';

import 'screens/welcome_page.dart';

void main() => runApp(const FoodSafeApp());

class FoodSafeApp extends StatelessWidget {
  const FoodSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeFood',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kGreen),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}
