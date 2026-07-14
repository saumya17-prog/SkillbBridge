import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return TextField(
      decoration: InputDecoration(
        hintText: "Search courses, skills...",
        hintStyle: TextStyle(
          fontSize: r.wp(4),
          color: Colors.grey,
        ),
        prefixIcon: Icon(
          Icons.search,
          color: AppColors.primary,
          size: r.wp(6),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(
          vertical: r.hp(1.8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(r.wp(4)),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(r.wp(4)),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}