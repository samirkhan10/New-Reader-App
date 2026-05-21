import 'package:flutter/material.dart';

import '../Bookmarks/bookmark_screen.dart';
import 'home_screen.dart';
import 'settings_screen.dart';

class BottomNavScreen
    extends StatefulWidget {
  const BottomNavScreen({
    super.key,
  });

  @override
  State<BottomNavScreen>
  createState() =>
      _BottomNavScreenState();
}

class _BottomNavScreenState
    extends State<
        BottomNavScreen> {
  int currentIndex = 0;

  final screens = [
    const HomeScreen(),
    const BookmarkScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar:
      BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Bookmarks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}