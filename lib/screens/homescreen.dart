
// import 'package:flutter/material.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Skillbridge"),
//         centerTitle: true,
//       ),
//       body: const Center(
//         child: Text(
//           "Welcome to Skillbridge!",
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:skillbridge/widgets/skillbridge_drawer.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/custom_searchbar.dart';
import '../widgets/category_card.dart';
import '../widgets/course_card.dart';
import '../widgets/continue_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      // key: _scaffoldkey,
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
                  CircleAvatar(
                    radius: r.wp(5),
                    backgroundColor: AppColors.primary,
                    child: Icon(
                      Icons.notifications_none,
                      color: Colors.white,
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
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              SizedBox(height: r.hp(0.5)),

              Text(
                "Let's upgrade your skills!",
                style: TextStyle(
                  fontSize: r.wp(4),
                  color: Colors.grey,
                ),
              ),

              SizedBox(height: r.hp(3)),

              const CustomSearchBar(),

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
                height: r.hp(13),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [

                    CategoryCard(
                      icon: Icons.code,
                      title: "Programming",
                    ),

                    CategoryCard(
                      icon: Icons.brush,
                      title: "Design",
                    ),

                    CategoryCard(
                      icon: Icons.business_center,
                      title: "Business",
                    ),

                    CategoryCard(
                      icon: Icons.campaign,
                      title: "Marketing",
                    ),

                  ],
                ),
              ),

              SizedBox(height: r.hp(3)),

              Text(
                "Popular Courses",
                style: TextStyle(
                  fontSize: r.wp(5),
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: r.hp(2)),

              const CourseCard(
                title: "Flutter Development",
                rating: "4.8",
                students: "2.4k",
                level: "Beginner",
              ),

              SizedBox(height: 15),

              const CourseCard(
                title: "UI/UX Design",
                rating: "4.9",
                students: "1.8k",
                level: "Intermediate",
              ),

              SizedBox(height: r.hp(3)),

              Text(
                "Continue Learning",
                style: TextStyle(
                  fontSize: r.wp(5),
                  fontWeight: FontWeight.bold,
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