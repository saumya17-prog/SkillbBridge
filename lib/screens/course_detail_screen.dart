import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseTitle;

  const CourseDetailScreen({
    super.key,
    required this.courseTitle,
  });

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  final List<Map<String, dynamic>> modules = [
    {
      "title": "Getting Started",
      "skills": "4 Skills",
      "progress": 1.0,
      "icon": Icons.rocket_launch,
    },
    {
      "title": "Widgets",
      "skills": "18 Skills",
      "progress": 0.45,
      "icon": Icons.widgets,
    },
    {
      "title": "Navigation",
      "skills": "10 Skills",
      "progress": 0.20,
      "icon": Icons.navigation,
    },
    {
      "title": "Firebase",
      "skills": "15 Skills",
      "progress": 0.0,
      "icon": Icons.local_fire_department,
    },
    {
      "title": "API Integration",
      "skills": "12 Skills",
      "progress": 0.0,
      "icon": Icons.cloud,
    },
    {
      "title": "Final Project",
      "skills": "1 Project",
      "progress": 0.0,
      "icon": Icons.workspace_premium,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        foregroundColor: AppColors.primary,
        title: Text(widget.courseTitle),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(r.wp(5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Banner
            Container(
              height: r.hp(22),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Icon(
                  Icons.laptop_mac_rounded,
                  size: r.wp(20),
                  color: AppColors.primary,
                ),
              ),
            ),

            SizedBox(height: r.hp(3)),

            Text(
              widget.courseTitle,
              style: TextStyle(
                fontSize: r.wp(7),
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            SizedBox(height: r.hp(1)),

            Row(
              children: const [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 5),
                Text("4.8"),
                SizedBox(width: 20),
                Icon(Icons.people, color: Colors.grey),
                SizedBox(width: 5),
                Text("2400 Students"),
              ],
            ),

            SizedBox(height: r.hp(2)),

            // Progress Card
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Overall Progress",
                    style: TextStyle(
                      fontSize: r.wp(4.5),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: r.hp(1.5)),

                  LinearProgressIndicator(
                    value: .32,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(20),
                    backgroundColor: Colors.grey.shade300,
                    color: AppColors.primary,
                  ),

                  SizedBox(height: r.hp(1)),

                  const Text("38 / 120 Skills Completed"),
                ],
              ),
            ),

            SizedBox(height: r.hp(3)),

            Text(
              "Modules",
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(2)),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: modules.length,
              itemBuilder: (context, index) {
                final module = modules[index];

                return Container(
                  margin: EdgeInsets.only(bottom: r.hp(2)),
                  padding: EdgeInsets.all(r.wp(4)),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.04),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [

                      CircleAvatar(
                        radius: r.wp(7),
                        backgroundColor:
                            AppColors.accent.withOpacity(.35),
                        child: Icon(
                          module["icon"],
                          color: AppColors.primary,
                        ),
                      ),

                      SizedBox(width: r.wp(4)),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              module["title"],
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: r.wp(4.3),
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: r.hp(.5)),

                            Text(
                              module["skills"],
                              style: TextStyle(
                                color: AppColors.subtitle,
                              ),
                            ),

                            SizedBox(height: r.hp(1)),

                            LinearProgressIndicator(
                              value: module["progress"],
                              minHeight: 7,
                              borderRadius:
                                  BorderRadius.circular(20),
                              backgroundColor:
                                  Colors.grey.shade300,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),

                      Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}