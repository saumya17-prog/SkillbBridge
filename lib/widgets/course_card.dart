import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CourseCard extends StatelessWidget {
  final String title;
  final String rating;
  final String students;
  final String level;

  // NEW
  final VoidCallback? onTap;

  const CourseCard({
    super.key,
    required this.title,
    required this.rating,
    required this.students,
    required this.level,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: r.hp(2)),
        padding: EdgeInsets.all(r.wp(4)),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Course Icon
            Container(
              width: r.wp(16),
              height: r.wp(16),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(.35),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.laptop_mac_rounded,
                color: AppColors.primary,
                size: r.wp(7),
              ),
            ),

            SizedBox(width: r.wp(4)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: r.wp(4.3),
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: r.hp(.7)),

                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 18,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        rating,
                        style: TextStyle(
                          color: AppColors.subtitle,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Icon(
                        Icons.people_alt_outlined,
                        color: AppColors.subtitle,
                        size: 18,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        students,
                        style: TextStyle(
                          color: AppColors.subtitle,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: r.hp(1)),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(.45),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      level,
                      style: TextStyle(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w600,
                        fontSize: r.wp(3.2),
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