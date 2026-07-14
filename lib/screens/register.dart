import 'package:flutter/material.dart';
import 'package:skillbridge/screens/login.dart';
import 'package:skillbridge/utils/responsive.dart';
import 'package:skillbridge/widgets/custom_button.dart';
import 'package:skillbridge/widgets/custom_textfield.dart';

import '../utils/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  String selectedRole="Student";
  @override
void dispose() {
  firstNameController.dispose();
  lastNameController.dispose();
  emailController.dispose();
  phoneController.dispose();
  passwordController.dispose();
  confirmPasswordController.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    Widget _roleCard({
  required String title,
  required IconData icon,
}) {
  return GestureDetector(
    onTap: () {
      setState(() {
        selectedRole = title;
      });
    },
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: selectedRole == title
            ? AppColors.primary
            : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColors.primary,
        ),
      ),
      child: Column(
        children: [

          Icon(
            icon,
            color: selectedRole == title
                ? Colors.white
                : AppColors.primary,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: selectedRole == title
                  ? Colors.white
                  : AppColors.primary,
            ),
          ),

        ],
      ),
    ),
  );
}

    return Scaffold(

      backgroundColor: AppColors.background,

      body: SafeArea(

        child: SingleChildScrollView(

          child: Column(

            children: [

              //---------------------------------------------
              // Header
              //---------------------------------------------

             Container(
  width: double.infinity,
  height: r.hp(24),

  decoration: BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(r.wp(9)),
      bottomRight: Radius.circular(r.wp(9)),
    ),
  ),

  child: SafeArea(
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: r.wp(5),
        vertical: r.hp(1.5),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Container(
                height: r.wp(12),
                width: r.wp(12),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.20),
                  shape: BoxShape.circle,
                ),

                child: IconButton(
                  splashRadius: r.wp(6),
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: r.wp(5),
                  ),
                ),
              ),

              Image.asset(
                "assets/images/skillbridge_logo.png",
                height: r.hp(7),
                fit: BoxFit.contain,
              ),
            ],
          ),

          SizedBox(height: r.hp(3.5)),

          Text(
            "CREATE ACCOUNT",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: r.wp(8),
            ),
          ),

          SizedBox(height: r.hp(0.8)),

          Text(
            "Join SkillBridge and Start Today",
            style: TextStyle(
              color: Colors.white70,
              fontSize: r.wp(4),
            ),
          ),
        ],
      ),
    ),
  ),
),
              //---------------------------------------------
              // Profile Avatar
              //---------------------------------------------
              Padding(padding: EdgeInsets.only(top: r.hp(2)),
                
               child:Transform.translate(

                offset: const Offset(0, -10),

                child: Stack(

                  children: [

                    CircleAvatar(

                      radius: r.wp(15),

                      backgroundColor: AppColors.primary,

                      child: Icon(

                        Icons.person,

                        size: r.wp(20),

                        color: Colors.white,

                      ),

                    ),

                    Positioned(

                      right: 2,
                      bottom: 2,

                      child: CircleAvatar(

                        radius: r.wp(4.5),


                        backgroundColor: Colors.white,

                        child: Icon(

                          Icons.camera_alt,

                          color: AppColors.primary,

                          size: r.wp(5),

                        ),

                      ),

                    ),

                  ],

                ),

              ),
          ),

             Padding(
  padding: EdgeInsets.symmetric(horizontal: r.wp(7)),
  child: Column(
    children: [

      SizedBox(height: r.hp(0.50)),

      //================ First & Last Name =================//

      Row(
        children: [

          Expanded(
            child: CustomTextField(
              controller: firstNameController,
              hint: "First Name",
              prefixIcon: Icons.person_outline,
            ),
          ),

          SizedBox(width: r.wp(4)),

          Expanded(
            child: CustomTextField(
              controller: lastNameController,
              hint: "Last Name",
              prefixIcon: Icons.person_outline,
            ),
          ),

        ],
      ),

      SizedBox(height: r.hp(2)),

      //================ Email =================//

      CustomTextField(
        controller: emailController,
        hint: "Email",
        prefixIcon: Icons.email_outlined,
        keyboardType: TextInputType.emailAddress,
      ),

      SizedBox(height: r.hp(2)),

      //================ Phone =================//

      CustomTextField(
        controller: phoneController,
        hint: "Phone Number",
        prefixIcon: Icons.phone_outlined,
        keyboardType: TextInputType.phone,
      ),

      SizedBox(height: r.hp(2)),
      //============Role===============//
      Text(
  "Select Your Role",
  style: TextStyle(
    fontSize: r.wp(4.8),
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  ),
),

SizedBox(height: r.hp(2)),

Row(
  children: [

    Expanded(
      child: _roleCard(
        title: "Student",
        icon: Icons.school,
      ),
    ),

    SizedBox(width: r.wp(3)),

    Expanded(
      child: _roleCard(
        title: "Expert",
        icon: Icons.workspace_premium,
      ),
    ),

    SizedBox(width: r.wp(3)),

    Expanded(
      child: _roleCard(
        title: "Freelancer",
        icon: Icons.work,
      ),
    ),

  ],
),

SizedBox(height: r.hp(3)),
      //================ Password =================//

      CustomTextField(
        controller: passwordController,
        hint: "Password",
        prefixIcon: Icons.lock_outline,
        isPassword: true,
      ),

      SizedBox(height: r.hp(2)),

      //================ Confirm Password =================//

      CustomTextField(
        controller: confirmPasswordController,
        hint: "Confirm Password",
        prefixIcon: Icons.lock_outline,
        isPassword: true,
      ),

      SizedBox(height: r.hp(3)),

      //================ Button =================//

      CustomButton(
        text: "SIGN UP",
        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const LoginScreen(),
            ),
          );

        },
      ),

      SizedBox(height: r.hp(3)),

      //================ Already Have Account =================//

      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            "Already have an account? ",
            style: TextStyle(
              fontSize: r.wp(4),
              color: AppColors.text,
            ),
          ),

          GestureDetector(
            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
              );

            },
            child: Text(
              "Login",
              style: TextStyle(
                fontSize: r.wp(4),
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),

        ],
      ),

      SizedBox(height: r.hp(3.5)),

      //================ Terms =================//

      Padding(
        padding: EdgeInsets.symmetric(horizontal: r.wp(2)),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontSize: r.wp(3.2),
              color: Colors.black54,
              height: 1.6,
            ),
            children: [

              const TextSpan(
                text: "By signing up, you agree to our ",
              ),

              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "Privacy Policy",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const TextSpan(
                text: " and ",
              ),

              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "Terms of Service",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const TextSpan(
                text: ".",
              ),

            ],
          ),
        ),
      ),

      SizedBox(height: r.hp(3)),

    ],
  ),
),      ],
      ),
        ),
  ),
);
  }
}