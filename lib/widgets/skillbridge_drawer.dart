import 'package:flutter/material.dart';
import 'package:skillbridge/screens/course_screen.dart';
import 'package:skillbridge/screens/expert_dashboard_screen.dart';
import 'package:skillbridge/screens/freelancer_dashboard_screen.dart';
import 'package:skillbridge/screens/profile.dart';
import 'package:skillbridge/screens/task_screen.dart';
import 'package:skillbridge/screens/wishlist_screen.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class SkillBridgeDrawer extends StatelessWidget {
  const SkillBridgeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Drawer(
  child: SafeArea(
    child: Column(
      children: [

        // Header
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(
            top: r.hp(3),
            bottom: r.hp(3),
          ),
          color: AppColors.primary,
          child: Column(
            children: [
              CircleAvatar(
                radius: r.wp(12),
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: r.wp(12),
                  color: AppColors.primary,
                ),
              ),

              SizedBox(height: r.hp(1.5)),

              Text(
                "Tinali",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: r.wp(5),
                ),
              ),

              Text(
                "tinali@gmail.com",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: r.wp(3.5),
                ),
              ),
            ],
          ),
        ),

        // Scrollable menu
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [

              ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Profile"),
                onTap: () {
                  
Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProfileScreen(),
        
      ),
    );
                },
              ),

              ListTile(
                leading: const Icon(Icons.school),
                title: const Text("Courses"),
                onTap: () {
Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CourseScreen(),
        
      ),
    );},
              ),

              ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text("Tasks"),
                onTap: () {
                  
Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TaskScreen(),
        
      ),
    );
                },
              ),

              ListTile(
                leading: const Icon(Icons.favorite),
                title: const Text("Wishlist"),
                onTap: () {
Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const WishlistScreen(),
        
      ),
    );},
              ),

              ListTile(
                leading: const Icon(Icons.workspace_premium),
                title: const Text("Expert Dashboard"),
                onTap: () {
Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ExpertDashboardScreen(),
        
      ),
    );},
              ),

              ListTile(
                leading: const Icon(Icons.work),
                title: const Text("Freelancer Dashboard"),
                onTap: () {
Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const FreelancerDashboardScreen(),
        
      ),
    );},
              ),

              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text("Notifications"),
                onTap: () {},
              ),

              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text("Settings"),
                onTap: () {},
              ),
            ],
          ),
        ),

        const Divider(height: 1),

        ListTile(
          leading: const Icon(
            Icons.logout,
            color: Colors.red,
          ),
          title: const Text(
            "Logout",
            style: TextStyle(color: Colors.red),
          ),
          onTap: () {Navigator.pushNamedAndRemoveUntil(
      context,
      '/login',
      (route) => false,
    );},
        ),
      ],
    ),
  ),
);  }
}
