import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class FreelancerDashboardScreen extends StatelessWidget {
  const FreelancerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Freelancer Dashboard"),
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
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: r.wp(4),
              mainAxisSpacing: r.hp(2),
              childAspectRatio: 1.2,
              children: const [

                DashboardCard(
                  title: "Active Gigs",
                  value: "08",
                  icon: Icons.work,
                  color: Colors.blue,
                ),

                DashboardCard(
                  title: "Completed",
                  value: "36",
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),

                DashboardCard(
                  title: "Proposals",
                  value: "14",
                  icon: Icons.description,
                  color: Colors.orange,
                ),

                DashboardCard(
                  title: "Earnings",
                  value: "₹48,600",
                  icon: Icons.currency_rupee,
                  color: Colors.purple,
                ),
              ],
            ),

            SizedBox(height: r.hp(3)),

            Text(
              "Active Projects",
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(2)),

            const GigCard(
              title: "Flutter Mobile App",
              client: "ABC Solutions",
              status: "In Progress",
            ),

            SizedBox(height: 15),

            const GigCard(
              title: "UI/UX Redesign",
              client: "TechNova",
              status: "Pending Review",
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

                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.search),
                  label: const Text("Browse Jobs"),
                ),

                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text("Create Gig"),
                ),

                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.folder),
                  label: const Text("My Projects"),
                ),

                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.account_balance_wallet),
                  label: const Text("Withdraw"),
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: EdgeInsets.all(r.wp(4)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              color: color,
              size: r.wp(8),
            ),

            SizedBox(height: r.hp(1)),

            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: r.wp(5),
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

class GigCard extends StatelessWidget {

  final String title;
  final String client;
  final String status;

  const GigCard({
    super.key,
    required this.title,
    required this.client,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    Color statusColor =
        status == "In Progress"
            ? Colors.orange
            : Colors.green;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(

        leading: const CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Icon(
            Icons.work,
            color: Colors.white,
          ),
        ),

        title: Text(title),

        subtitle: Text("Client: $client"),

        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}