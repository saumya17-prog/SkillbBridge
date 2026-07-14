import 'package:flutter/material.dart';
import 'package:skillbridge/screens/course_screen.dart';
import 'package:skillbridge/screens/homescreen.dart';
import 'package:skillbridge/screens/profile.dart';
import 'package:skillbridge/screens/task_screen.dart';
import 'package:skillbridge/screens/wishlist_screen.dart';

import '../utils/app_colors.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    CourseScreen(),
    TaskScreen(),
    WishlistScreen(),
    ProfileScreen(),
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        elevation: 8,

        selectedItemColor: AppColors.primary,

        unselectedItemColor: Colors.grey,

        selectedFontSize: 12,

        unselectedFontSize: 12,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.school_rounded),
            label: "Courses",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_rounded),
            label: "Tasks",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline_rounded),
            label: "Wishlist",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}