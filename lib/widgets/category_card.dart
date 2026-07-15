import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const CategoryCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Container(
      width: r.wp(26),
      margin: EdgeInsets.only(right: r.wp(4)),
      padding: EdgeInsets.symmetric(
        horizontal: r.wp(2),
        vertical: r.hp(1.5),
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: r.wp(6),
            backgroundColor: AppColors.secondary.withOpacity(.35),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: r.wp(5),
            ),
          ),

          SizedBox(height: r.hp(0.8)),

          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: r.wp(3.3),
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }
}