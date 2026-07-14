import 'package:flutter/material.dart';
import 'package:skillbridge/utils/app_colors.dart';
import 'package:skillbridge/utils/responsive.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(r.wp(5)),
          child: Column(
            children: [

              /// Profile Image
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: r.wp(18),
                    backgroundColor: AppColors.primary,
                    child: Icon(
                      Icons.person,
                      size: r.wp(18),
                      color: Colors.white,
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: IconButton(
                      onPressed: () {
                        // Change profile picture
                      },
                      icon: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: r.hp(2)),

              Text(
                "Tinali Bhalodiya",
                style: TextStyle(
                  fontSize: r.wp(6),
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: r.hp(0.5)),

              Text(
                "tinali@gmail.com",
                style: TextStyle(
                  fontSize: r.wp(4),
                  color: Colors.grey,
                ),
              ),

              SizedBox(height: r.hp(3)),

              /// Information Card
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(r.wp(4)),
                  child: Column(
                    children: [

                      buildTile(
                        Icons.person,
                        "Full Name",
                        "Tinali Bhalodiya",
                      ),

                      const Divider(),

                      buildTile(
                        Icons.email,
                        "Email",
                        "tinali@gmail.com",
                      ),

                      const Divider(),

                      buildTile(
                        Icons.phone,
                        "Phone",
                        "+91 9876543210",
                      ),

                      const Divider(),

                      buildTile(
                        Icons.location_on,
                        "Location",
                        "Gujarat, India",
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: r.hp(3)),

              /// Statistics
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  statCard(
                    r,
                    "12",
                    "Courses",
                    Icons.school,
                  ),

                  statCard(
                    r,
                    "8",
                    "Wishlist",
                    Icons.favorite,
                  ),

                  statCard(
                    r,
                    "5",
                    "Certificates",
                    Icons.workspace_premium,
                  ),
                ],
              ),

              SizedBox(height: r.hp(4)),

              /// Edit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to edit profile
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text("Edit Profile"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      vertical: r.hp(2),
                    ),
                  ),
                ),
              ),

              SizedBox(height: r.hp(2)),

              /// Logout Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: ()  {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login',
      (route) => false,
    );

            },
                  icon: const Icon(
                    Icons.logout,
                    color: Colors.red,
                  ),
                  label: const Text(
                    "Logout",
                    style: TextStyle(color: Colors.red),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: r.hp(2),
                    ),
                    side: const BorderSide(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTile(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.primary,
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }

  Widget statCard(
      Responsive r,
      String value,
      String title,
      IconData icon,
      ) {
    return Card(
      elevation: 2,
      child: Container(
        width: r.wp(26),
        padding: EdgeInsets.symmetric(
          vertical: r.hp(2),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: r.wp(7),
            ),
            SizedBox(height: r.hp(1)),
            Text(
              value,
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}