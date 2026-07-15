import 'package:flutter/material.dart';
import 'package:skillbridge/widgets/skillbridge_drawer.dart';
import 'course_screen.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/category_card.dart';
import '../widgets/continue_card.dart';
import '../widgets/course_card.dart';
import '../widgets/custom_searchbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String searchText = "";

  final List<Map<String, String>> courses = [

    {
      "title": "Flutter Development",
      "rating": "4.8",
      "students": "2.4k",
      "level": "Beginner",
    },  

    {
      "title": "Java Programming",
      "rating": "4.7",
      "students": "3.1k",
      "level": "Beginner",
    },

    {
      "title": "Python Masterclass",
      "rating": "4.9",
      "students": "2.2k",
      "level": "Advanced",
    },

    {
      "title": "C++ Programming",
      "rating": "4.6",
      "students": "1.9k",
      "level": "Intermediate",
    },

    {
      "title": "UI/UX Design",
      "rating": "4.9",
      "students": "1.8k",
      "level": "Intermediate",
    },

    {
      "title": "Graphic Design",
      "rating": "4.7",
      "students": "1.5k",
      "level": "Beginner",
    },

    {
      "title": "Business Analytics",
      "rating": "4.8",
      "students": "2.0k",
      "level": "Advanced",
    },

    {
      "title": "Entrepreneurship",
      "rating": "4.5",
      "students": "1.3k",
      "level": "Intermediate",
    },

    {
      "title": "Digital Marketing",
      "rating": "4.6",
      "students": "2.1k",
      "level": "Beginner",
    },

    {
      "title": "Social Media Marketing",
      "rating": "4.7",
      "students": "1.7k",
      "level": "Intermediate",
    },

  ];

  List<Map<String, String>> get filteredCourses {

    if (searchText.isEmpty) {
      return courses;
    }

    return courses.where((course) {

      return course["title"]!
          .toLowerCase()
          .contains(searchText.toLowerCase());

    }).toList();
  }

  @override
  Widget build(BuildContext context) {

    final r = Responsive(context);
    return Scaffold(
  backgroundColor: AppColors.background,
  drawer: const SkillBridgeDrawer(),

  body: SafeArea(
    child: SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: r.wp(5),
        vertical: r.hp(2),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //================ Header =================//

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Builder(
                builder: (context) {
                  return IconButton(
                    icon: Icon(
                      Icons.menu_rounded,
                      size: r.wp(8),
                      color: AppColors.primary,
                    ),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  );
                },
              ),

              Container(
  width: r.wp(12),
  height: r.wp(12),
  decoration: BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(15),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: Icon(
    Icons.notifications_none_rounded,
    color: AppColors.primary,
    size: r.wp(6),
  ),
),

            ],
          ),

          SizedBox(height: r.hp(3)),

          Text(
  "Hello, Tinali 👋",
  style: TextStyle(
    fontSize: r.wp(7),
    fontWeight: FontWeight.w700,
    color: AppColors.text,
    letterSpacing: .3,
  ),
),
          SizedBox(height: r.hp(0.5)),

          Text(
            "Let's upgrade your skills!",
            style: TextStyle(
              fontSize: r.wp(4),
              color: AppColors.subtitle,
            ),
          ),

          SizedBox(height: r.hp(3)),

          //================ SEARCH =================//

          CustomSearchBar(
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
          ),

          SizedBox(height: r.hp(3)),

          Text(
            "Categories",
            style: TextStyle(
              fontSize: r.wp(5),
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: r.hp(2)),

          SizedBox(
            height: r.hp(16),
            child: ListView(
              scrollDirection: Axis.horizontal,

             children: [

  GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CourseScreen(
            selectedCategory: "Programming",
          ),
        ),
      );
    },
    child: const CategoryCard(
      icon: Icons.code,
      title: "Programming",
    ),
  ),

  GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CourseScreen(
            selectedCategory: "Design",
          ),
        ),
      );
    },
    child: const CategoryCard(
      icon: Icons.brush,
      title: "Design",
    ),
  ),

  GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CourseScreen(
            selectedCategory: "Business",
          ),
        ),
      );
    },
    child: const CategoryCard(
      icon: Icons.business_center,
      title: "Business",
    ),
  ),

  GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CourseScreen(
            selectedCategory: "Marketing",
          ),
        ),
      );
    },
    child: const CategoryCard(
      icon: Icons.campaign,
      title: "Marketing",
    ),
  ),

],
            ),
          ),

          SizedBox(height: r.hp(3)),

         Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [

    Text(
      "Popular Courses",
      style: TextStyle(
        fontSize: r.wp(5),
        fontWeight: FontWeight.bold,
      ),
    ),

    TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CourseScreen(),
          ),
        );
      },
      child: const Text("See All"),
    ),

  ],
),
          SizedBox(height: r.hp(2)),
          if (filteredCourses.isEmpty)
  Padding(
    padding: EdgeInsets.symmetric(vertical: r.hp(5)),
    child: Center(
      child: Text(
        "No course found",
        style: TextStyle(
          fontSize: r.wp(4.5),
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  )
else
  ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: filteredCourses.length > 4
    ? 4
    : filteredCourses.length,
    separatorBuilder: (_, __) => const SizedBox(height: 15),
    itemBuilder: (context, index) {
      final course = filteredCourses[index];

      return CourseCard(
        title: course["title"]!,
        rating: course["rating"]!,
        students: course["students"]!,
        level: course["level"]!,
      );
    },
  ),

SizedBox(height: r.hp(3)),

Text(
  "Continue Learning",
  style: TextStyle(
    fontSize: r.wp(5),
    fontWeight: FontWeight.w700,
color: AppColors.text,
  ),
),

SizedBox(height: r.hp(2)),

const ContinueCard(),

       SizedBox(height: r.hp(3)),
        ],
      ),
    ),
  ),
);
  }   
}    