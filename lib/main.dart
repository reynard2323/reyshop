import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Import all your screens

void main() {
  runApp(const ReyShopApp());
}

class ReyShopApp extends StatelessWidget {
  const ReyShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REY SHOP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Using a custom font (like 'Bebas Neue' for the bold look) would be here
        // For simplicity, we'll rely on default settings + constants.
        primarySwatch: Colors.brown,
        useMaterial3: false,
      ),
      // Start with the Login Screen
      home: const LoginScreen(),
    );
  }
}