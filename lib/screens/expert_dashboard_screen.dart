import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class ExpertDashboardScreen extends StatelessWidget {
  const ExpertDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Expert Dashboard"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(r.wp(5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Welcome, Tinali 👋",
              style: TextStyle(
                fontSize: r.wp(6),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(3)),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: r.wp(4),
              mainAxisSpacing: r.hp(2),
              childAspectRatio: 0.95,
              children: const [

                DashboardCard(
                  title: "Rating",
                  value: "4.9",
                  icon: Icons.star,
                  color: Colors.amber,
                ),

                DashboardCard(
                  title: "Courses",
                  value: "12",
                  icon: Icons.school,
                  color: Colors.blue,
                ),

                DashboardCard(
                  title: "Students",
                  value: "280",
                  icon: Icons.people,
                  color: Colors.green,
                ),

                DashboardCard(
                  title: "Earnings",
                  value: "₹25,400",
                  icon: Icons.currency_rupee,
                  color: Colors.orange,
                ),
              ],
            ),

            SizedBox(height: r.hp(3)),

            Text(
              "Recent Requests",
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(2)),

            const RequestCard(
              title: "Flutter Development",
              student: "Rahul",
              date: "Today",
            ),

            SizedBox(height: 15),

            const RequestCard(
              title: "UI/UX Design",
              student: "Priya",
              date: "Yesterday",
            ),

            SizedBox(height: r.hp(3)),

            Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(2)),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [

                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Create Course"),
                ),

                ElevatedButton(
                  onPressed: () {},
                  child: const Text("My Courses"),
                ),

                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Students"),
                ),

                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Analytics"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Card(
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(r.wp(4)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(icon, color: color, size: r.wp(8)),

            SizedBox(height: r.hp(1)),

            Text(
              value,
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(.5)),

            Text(title),
          ],
        ),
      ),
    );
  }
}

class RequestCard extends StatelessWidget {
  final String title;
  final String student;
  final String date;

  const RequestCard({
    super.key,
    required this.title,
    required this.student,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text("Student: $student\n$date"),
        trailing: Wrap(
          spacing: 8,
          children: [

            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.check_circle,
                color: Colors.green,
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.cancel,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}