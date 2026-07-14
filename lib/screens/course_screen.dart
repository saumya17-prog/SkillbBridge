import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/course_card.dart';
import '../widgets/custom_searchbar.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  int selectedCategory = 0;

  final List<String> categories = [
    "All",
    "Programming",
    "Design",
    "Business",
    "Marketing",
  ];

  final List<Map<String, String>> courses = [
    // Programming
    {
      "title": "Flutter Development",
      "category": "Programming",
      "rating": "4.8",
      "students": "2400",
      "level": "Beginner",
    },
    {
      "title": "Java Programming",
      "category": "Programming",
      "rating": "4.7",
      "students": "3100",
      "level": "Beginner",
    },
    {
      "title": "Python Masterclass",
      "category": "Programming",
      "rating": "4.9",
      "students": "2200",
      "level": "Advanced",
    },
    {
      "title": "C++ Programming",
      "category": "Programming",
      "rating": "4.6",
      "students": "1900",
      "level": "Intermediate",
    },

    // Design
    {
      "title": "UI/UX Design",
      "category": "Design",
      "rating": "4.9",
      "students": "1800",
      "level": "Intermediate",
    },
    {
      "title": "Graphic Design",
      "category": "Design",
      "rating": "4.7",
      "students": "1700",
      "level": "Beginner",
    },
    {
      "title": "Figma Essentials",
      "category": "Design",
      "rating": "4.8",
      "students": "1600",
      "level": "Beginner",
    },

    // Business
    {
      "title": "Business Analytics",
      "category": "Business",
      "rating": "4.8",
      "students": "2100",
      "level": "Advanced",
    },
    {
      "title": "Entrepreneurship",
      "category": "Business",
      "rating": "4.6",
      "students": "1500",
      "level": "Intermediate",
    },

    // Marketing
    {
      "title": "Digital Marketing",
      "category": "Marketing",
      "rating": "4.7",
      "students": "2000",
      "level": "Intermediate",
    },
    {
      "title": "Social Media Marketing",
      "category": "Marketing",
      "rating": "4.6",
      "students": "1800",
      "level": "Beginner",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final filteredCourses = selectedCategory == 0
        ? courses
        : courses
            .where(
              (course) =>
                  course["category"] == categories[selectedCategory],
            )
            .toList();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.primary,
        title: const Text(
          "Courses",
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
            const CustomSearchBar(),

            SizedBox(height: r.hp(2)),

            SizedBox(
              height: r.hp(5),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,

                itemCount: categories.length,

                separatorBuilder: (_, __) =>
                    SizedBox(width: r.wp(2)),

                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: Chip(
                      label: Text(categories[index]),

                      backgroundColor: selectedCategory == index
                          ? AppColors.primary
                          : Colors.white,

                      labelStyle: TextStyle(
                        color: selectedCategory == index
                            ? Colors.white
                            : AppColors.primary,
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: r.hp(3)),

            Text(
              selectedCategory == 0
                  ? "Popular Courses"
                  : "${categories[selectedCategory]} Courses",
              style: TextStyle(
                fontSize: r.wp(5),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: r.hp(2)),

            Expanded(
              child: ListView.builder(
                itemCount: filteredCourses.length,

                itemBuilder: (context, index) {
                  final course = filteredCourses[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: CourseCard(
                      title: course["title"]!,
                      rating: course["rating"]!,
                      students: course["students"]!,
                      level: course["level"]!,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}