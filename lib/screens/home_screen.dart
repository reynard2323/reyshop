import 'package:flutter/material.dart';
import '../constants.dart';
import 'pay_screen.dart'; 
import 'settings_screen.dart';

// State to manage the active screen from the bottom navigation
class HomeScreen extends StatefulWidget {
  // Property to set the initial tab index (used when returning from PayScreen)
  final int initialIndex; 
  
  const HomeScreen({super.key, this.initialIndex = 0});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _selectedIndex; 

  @override
  void initState() {
    super.initState();
    // Initialize the selected index based on the argument passed
    _selectedIndex = widget.initialIndex; 
  }

  static final List<Widget> _widgetOptions = <Widget>[
    const _HomePageContent(), // Home Content (Index 0)
    const Center(child: Text("Cart Screen Placeholder", style: TextStyle(fontSize: 24))), 
    const SettingsScreen(), // Account/Settings (Index 2)
  ];

  void _onItemTapped(int index) {
    if (index == 1) {
      // For the cart icon, navigate directly to the Pay Screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const PayScreen()),
      );
      return; 
    }
    
    setState(() {
      _selectedIndex = index;
    });
  }

  // --- Common AppBar Builder ---
  AppBar _buildAppBar(int index) {
    String title = 'Homepage';
    if (index == 2) title = 'Setting'; 
    
    return AppBar(
      backgroundColor: kPrimaryBrown,
      automaticallyImplyLeading: false, 
      centerTitle: true,
      title: Text(
        title,
        style: const TextStyle(
          color: kHeaderTextColor,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // --- Common Bottom Navigation Bar Builder ---
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      backgroundColor: kPrimaryBrown,
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home, size: 30, color: _selectedIndex == 0 ? Colors.white : Colors.white70),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart, size: 30, color: _selectedIndex == 1 ? Colors.white : Colors.white70),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person, size: 30, color: _selectedIndex == 2 ? Colors.white : Colors.white70),
          label: '',
        ),
      ],
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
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
      appBar: _buildAppBar(_selectedIndex),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }
}


// --- Homepage Content (The main carousel view with working indicators) ---
class _HomePageContent extends StatefulWidget {
  const _HomePageContent();

  @override
  State<_HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<_HomePageContent> {
  final PageController _pageController = PageController(viewportFraction: 0.6);
  int _currentPage = 1; // Start on index 1 (the red/white shoe)

  @override
  void initState() {
    super.initState();
    
    // Jump to the initial page index (1) after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_pageController.hasClients) {
        _pageController.jumpToPage(1); 
      }
    });

    // Listener to update the page indicator when the user scrolls
    _pageController.addListener(() {
      if (_pageController.page != null) {
        int next = _pageController.page!.round(); 
        if (_currentPage != next) {
          setState(() {
            _currentPage = next;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // List of images for the carousel
    final List<String> shoeImages = [
      'assets/images/shoe_side_1.png', // Index 0
      'assets/images/shoe_red_white.png', // Index 1
      'assets/images/shoe_side_2.png', // Index 2
    ];

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 30.0, bottom: 20.0),
          child: Text(
            'Shop Now',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: kBodyTextColor,
            ),
          ),
        ),
        
        // Product Carousel
        SizedBox(
          height: 250, 
          child: PageView.builder(
            controller: _pageController, 
            itemCount: shoeImages.length,
            itemBuilder: (context, index) {
              // Calculate the scaling factor for the page transition effect
              double scale = 1.0;
              // CORRECTED: Check hasClients on _pageController and ensure page is not null
              if (_pageController.hasClients && _pageController.page != null) { 
                // Get how far the page is from the center
                scale = 1.0 - (_pageController.page! - index).abs() * 0.2; 
              }
              
              return Center(
                child: Transform.scale(
                  scale: scale,
                  child: SizedBox(
                    height: 250,
                    width: 250,
                    child: Image.asset(shoeImages[index], fit: BoxFit.contain),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 30.0),
        
        // Carousel Indicators (The three dots)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(shoeImages.length, (index) {
            bool isActive = index == _currentPage; // Check against the current page state
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 5.0),
              width: isActive ? 25.0 : 15.0, // Active dot is larger
              height: isActive ? 25.0 : 15.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // ignore: deprecated_member_use
                color: isActive ? kPrimaryBrown : kPrimaryBrown.withOpacity(0.5),
              ),
            );
          }),
        ),
      ],
    );
  }
}