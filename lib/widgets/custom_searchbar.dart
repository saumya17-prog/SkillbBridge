import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CustomSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final String hintText;

  const CustomSearchBar({
    super.key,
    this.onChanged,
    this.hintText = "Search courses, skills...",
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return SizedBox(
      height: r.hp(6),
      child: TextField(
        onChanged: onChanged,
        cursorColor: AppColors.primary,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: r.wp(3.8),
            color: AppColors.subtitle,
            fontWeight: FontWeight.w500,
          ),

          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.primary,
            size: r.wp(5.5),
          ),

          filled: true,
          fillColor: AppColors.white,

          contentPadding: EdgeInsets.symmetric(
            vertical: r.hp(1.6),
            horizontal: r.wp(2),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.border,
              width: 1.2,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.primary,
              width: 1.5,
            ),
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}