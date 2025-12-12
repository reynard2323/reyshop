import 'package:flutter/material.dart';
import '../constants.dart';
import 'home_screen.dart'; // We need this to navigate back to the main state

class PayScreen extends StatelessWidget {
  const PayScreen({super.key});

  // Reusable Bottom Nav Bar - NOW FULLY NAVIGATIONAL
  Widget _buildBottomNavBar(BuildContext context) {
    // Function to navigate back to the HomeScreen and select a specific index
    void navigateToHomeWithIndex(int index) {
      // Pop the current screen (PayScreen)
      Navigator.pop(context); 
      
      // Since we just popped, we are back on HomeScreen. 
      // We now need a way to tell HomeScreen to change its state.
      // However, since HomeScreen is a StatefulWidget and its state 
      // is already managed, the cleanest way is often to use a key 
      // or a global state manager. For simplicity here, we'll rely 
      // on the fact that if the user clicks Home or Account, they 
      // typically expect to go back to the top of the stack.
      
      // *** Simplified Navigation Logic ***
      // We use pushReplacement to replace the PayScreen with the HomeScreen 
      // initialized to the correct index. 
      // NOTE: For a real app, passing an argument on pop is better.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(initialIndex: index)),
      );
    }
    
    return BottomNavigationBar(
      backgroundColor: kPrimaryBrown,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home, size: 30),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart, size: 30), 
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person, size: 30),
          label: '',
        ),
      ],
      // The current screen (PayScreen) is logically part of the Cart flow (index 1)
      currentIndex: 1, 
      onTap: (index) {
        if (index == 0) {
          // Home
          navigateToHomeWithIndex(0);
        } else if (index == 2) {
          // Account/Settings
          navigateToHomeWithIndex(2);
        }
        // If index == 1 (Cart), do nothing or close the screen. 
        // We'll leave it as navigating to the current screen which does nothing.
      },
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      type: BottomNavigationBarType.fixed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryBrown,
        centerTitle: true,
        automaticallyImplyLeading: false, 
        title: const Text(
          'Pay',
          style: TextStyle(
            color: kHeaderTextColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // ... [Rest of the body code remains the same]
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/images/nike_white_shoes.png',
                  height: 180,
                ),
              ),
              const SizedBox(height: 30.0),
              
              const Text(
                'Nike White Shoes',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: kBodyTextColor,
                ),
              ),
              const SizedBox(height: 10.0),
              
              const Text(
                '₱ 2,000',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: kBodyTextColor,
                ),
              ),
              const SizedBox(height: 50.0),
              
              SizedBox(
                width: 250,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Proceeding to Checkout...')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryBrown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: const Text(
                    'Continue',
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
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }
}