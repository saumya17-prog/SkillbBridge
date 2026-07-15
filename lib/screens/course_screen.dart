import 'package:flutter/material.dart';
import 'course_detail_screen.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/course_card.dart';

class CourseScreen extends StatefulWidget {
  final String selectedCategory;

  const CourseScreen({
    super.key,
    this.selectedCategory = "All",
  });

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  @override
void initState() {
  super.initState();

  if (widget.selectedCategory != "All") {
    selectedCategory = categories.indexOf(widget.selectedCategory);

    if (selectedCategory == -1) {
      selectedCategory = 0; 
    }
  }
}
  int selectedCategory = 0;

  String searchText = "";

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

    final filteredCourses = courses.where((course) {
  final matchesCategory = selectedCategory == 0 ||
      course["category"] == categories[selectedCategory];

  final matchesSearch = course["title"]!
      .toLowerCase()
      .contains(searchText.toLowerCase());

  return matchesCategory && matchesSearch;
}).toList();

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

            TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search courses...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),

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
              child: filteredCourses.isEmpty
                  ? const Center(
                      child: Text(
                        "No courses found",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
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
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CourseDetailScreen(
            courseTitle: course["title"]!,
          ),
        ),
      );
    },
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