import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class ContinueCard extends StatelessWidget {
  const ContinueCard({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(r.wp(4)),
      ),
      child: Padding(
        padding: EdgeInsets.all(r.wp(4)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Flutter Bootcamp",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: r.wp(4.5),
              ),
            ),

            SizedBox(height: r.hp(1.5)),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: 0.70,
                minHeight: 8,
                color: AppColors.primary,
                backgroundColor: Colors.grey.shade300,
              ),
            ),

            SizedBox(height: r.hp(1.5)),

            Text(
              "70% Completed",
              style: TextStyle(
                color: Colors.grey,
                fontSize: r.wp(3.5),
              ),
            ),

          ],
        ),
      ),
    );
  }
}