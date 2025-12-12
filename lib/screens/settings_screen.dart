import 'package:flutter/material.dart';
import '../constants.dart';
import 'login_screen.dart'; // To navigate back to login on logout

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // User Icon (Silhouette)
            const Icon(
              Icons.person,
              size: 150,
              color: kPrimaryBrown,
            ),
            const SizedBox(height: 20.0),
            
            // User Name
            const Text(
              'Reynard Lozano',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kBodyTextColor,
              ),
            ),
            const SizedBox(height: 60.0),
            
            // Logout Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Simulate logout by navigating back to the Login screen
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (Route<dynamic> route) => false, // Remove all previous routes
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kDarkButton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                child: const Text(
                  'Logout',
                  style: TextStyle(
                    color: kHeaderTextColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 100.0), // Spacer above the bottom nav area
          ],
        ),
      ),
    );
  }
}