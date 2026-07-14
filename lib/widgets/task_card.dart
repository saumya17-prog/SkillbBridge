import 'package:flutter/material.dart';

import '../utils/responsive.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String client;
  final String status;

  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.client,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    Color statusColor = Colors.green;

    if (status == "In Progress") {
      statusColor = Colors.orange;
    } else if (status == "Completed") {
      statusColor = Colors.blue;
    }

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: EdgeInsets.all(r.wp(4)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: TextStyle(
                fontSize: r.wp(4.8),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(1)),

            Text(description),

            SizedBox(height: r.hp(1.5)),

            Row(
              children: [

                const Icon(Icons.person_outline, size: 18),

                SizedBox(width: r.wp(2)),

                Text(client),

                const Spacer(),

                Container(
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}