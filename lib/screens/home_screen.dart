
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_font.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Tracks the currently selected page
  int _selectedIndex = 0;

  // Controls the PageView
  final PageController _pageController = PageController();

  // List of Screens
  final List<Widget> _screens = const [
    NewsFeedScreen(),
    NotificationScreen(),
      ProfileScreen(),
  ];

  // Dynamic AppBar Titles
  final List<String> _titles = [
    'Peacebook',
    'Notifications',
    'Neomi Gabejan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Dynamic AppBar
      appBar: AppBar(
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomFont(
          text: _titles[_selectedIndex],
          fontSize: 25.sp,
          color: FB_PRIMARY,
        ),
      ),

      // PageView
      body: PageView(
        controller: _pageController,
        children: _screens,
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: _selectedIndex,
        selectedItemColor: FB_PRIMARY,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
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
    );
  }

  // Navigation Function
  void _onTappedBar(int value) {
    _pageController.jumpToPage(value);
  }

  // Dispose PageController
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
