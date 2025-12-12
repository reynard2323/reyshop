import 'package:flutter/material.dart';
import '../constants.dart';
import 'home_screen.dart'; // To navigate after login

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Rey Shop Logo (Replace with your asset)
              // Assuming a circular container for the logo background
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.cyan.shade100, // Light cyan background
                ),
                child: Center(
                  // Placeholder for the custom logo image
                  child: Image.asset(
                    'assets/images/rey_shop_logo.png', 
                    height: 120,
                  ),
                ),
              ),
              const SizedBox(height: 15.0),
              // "REY SHOP" Text
              const Text(
                'REY SHOP',
                style: TextStyle(
                  color: kPrimaryBrown,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40.0),
              
              // Email Input Field
              _buildInputButton(label: 'Email'),
              const SizedBox(height: 20.0),
              
              // Password Input Field
              _buildInputButton(label: 'Password', isPassword: true),
              const SizedBox(height: 40.0),
              
              // Login Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to Homepage on Login
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryBrown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      color: kHeaderTextColor,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for the custom-styled input/button
  Widget _buildInputButton({required String label, bool isPassword = false}) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: kDarkButton,
        borderRadius: BorderRadius.circular(10.0),
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 20.0),
      child: Text(
        label,
        style: const TextStyle(
          color: kHeaderTextColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}