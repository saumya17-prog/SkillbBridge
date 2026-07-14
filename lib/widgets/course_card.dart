import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CourseCard extends StatelessWidget {
  final String title;
  final String rating;
  final String students;
  final String level;

  const CourseCard({
    super.key,
    required this.title,
    required this.rating,
    required this.students,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(r.wp(4)),
      ),
      child: Padding(
        padding: EdgeInsets.all(r.wp(4)),
        child: Row(
          children: [

            Container(
              height: r.wp(18),
              width: r.wp(18),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.15),
                borderRadius: BorderRadius.circular(r.wp(4)),
              ),
              child: Icon(
                Icons.school,
                color: AppColors.primary,
                size: r.wp(9),
              ),
            ),

            SizedBox(width: r.wp(4)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: r.wp(4.3),
                    ),
                  ),

                  SizedBox(height: r.hp(.8)),

                  Row(
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),

                      SizedBox(width: r.wp(1)),

                      Text(rating),

                      SizedBox(width: r.wp(4)),

                      const Icon(
                        Icons.people,
                        color: Colors.grey,
                        size: 18,
                      ),

                      SizedBox(width: r.wp(1)),

                      Text(students),

                    ],
                  ),

                  SizedBox(height: r.hp(.8)),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: r.wp(3),
                      vertical: r.hp(.5),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      level,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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