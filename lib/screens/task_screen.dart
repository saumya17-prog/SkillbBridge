import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/task_card.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.primary,
        title: const Text(
          "My Tasks",
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(r.wp(5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TextField(
              decoration: InputDecoration(
                hintText: "Search Tasks",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            SizedBox(height: r.hp(2)),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  Chip(
                    label: const Text("All"),
                    backgroundColor: AppColors.primary,
                    labelStyle:
                        const TextStyle(color: Colors.white),
                  ),

                  SizedBox(width: r.wp(2)),

                  const Chip(label: Text("Open")),

                  SizedBox(width: r.wp(2)),

                  const Chip(label: Text("In Progress")),

                  SizedBox(width: r.wp(2)),

                  const Chip(label: Text("Completed")),

                ],
              ),
            ),

            SizedBox(height: r.hp(3)),

            Text(
              "Today's Tasks",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: r.wp(5),
              ),
            ),

            SizedBox(height: r.hp(2)),

            Expanded(
              child: ListView(
                children: const [

                  TaskCard(
                    title: "Flutter Login UI",
                    description:
                        "Build responsive login page",
                    client: "Rahul",
                    status: "Open",
                  ),

                  SizedBox(height: 15),

                  TaskCard(
                    title: "UI/UX Design",
                    description:
                        "Design five mobile screens",
                    client: "Priya",
                    status: "In Progress",
                  ),

                  SizedBox(height: 15),

                  TaskCard(
                    title: "Java Assignment",
                    description:
                        "OOP Project",
                    client: "Amit",
                    status: "Completed",
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}