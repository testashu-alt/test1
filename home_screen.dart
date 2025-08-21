import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'food_listings_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  bool _isLoggedIn = false;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const FoodListingsScreen(),
    const NotificationsScreen(),
    const ProfileScreen(),
  ];

  void _updateLoginStatus(bool isLoggedIn, String userName) {
    setState(() {
      _isLoggedIn = isLoggedIn;
    });
  }


  @override
  Widget build(BuildContext context) {
    return _isLoggedIn ? _buildMainApp() : LoginScreen(onLogin: _updateLoginStatus);
  }

  Widget _buildMainApp() {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.restaurant, color: Color(0xFF2E86C1)),
            const SizedBox(width: 10),
            Text(
              'FoodSave',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w800,
                fontSize: 24, color:Colors.black12,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              _pageController.jumpToPage(3);
              setState(() {
                _currentIndex = 3;
              });
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: PageView(
        controller: _pageController,
        children: _screens,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          _pageController.jumpToPage(index);
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E86C1),
        unselectedItemColor: const Color(0xFF7F8C8D),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.food_bank),
            label: 'Listings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 1
          ? FloatingActionButton(
              onPressed: () {
                
              },
              backgroundColor: const Color(0xFF2E86C1),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }
}

class AddFoodDialog {
  const AddFoodDialog();
}