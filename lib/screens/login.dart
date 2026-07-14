import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skillbridge/screens/bottom_nav_screen.dart';
// import 'package:skillbridge/screens/homescreen.dart';
import 'package:skillbridge/screens/register.dart';

import '../utils/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.background,
      body: SafeArea(
  child: SingleChildScrollView(
    child: ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height,
      ),
      child: IntrinsicHeight(
        child: Column(
    children: [

      //================ HEADER =================//

      Container(
        width: double.infinity,
        height: r.hp(22),
        decoration: const BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(35),
            bottomRight: Radius.circular(35),
          ),
        ),
        child: Center(
          child: Image.asset(
            "assets/images/skillbridge_logo.png",
            height: r.hp(20),
          ),
        ),
      ),

      //================ BODY =================//

      Expanded(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: r.wp(7)),
          child: Column(
            children: [

              SizedBox(height: r.hp(2.5)),

              Text(
                "WELCOME BACK!!",
                style: TextStyle(
                  fontSize: r.wp(7.5),
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              SizedBox(height: r.hp(3)),

             CustomTextField(
  controller: emailController,
  hint: "Email",
  prefixIcon: Icons.email_outlined,
),
              SizedBox(height: r.hp(2)),

              CustomTextField(
  controller: passwordController,
  hint: "Password",
  prefixIcon: Icons.lock_outline,
  isPassword: true,
),

              SizedBox(height: r.hp(0.5)),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot password?",
                    style: TextStyle(
                      fontSize: r.wp(3.8),
                      color: AppColors.text,
                    ),
                  ),
                ),
              ),

              SizedBox(height: r.hp(1)),

              CustomButton(
                text: "LOGIN",
                onPressed: () {Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const BottomNavScreen(),
    ),
  );},
              ),

              SizedBox(height: r.hp(2.5)),

              Row(
                children: [
                  const Expanded(
                    child: Divider(
                      color: AppColors.primary,
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: r.wp(3)),
                    child: Text(
                      "or continue with",
                      style: TextStyle(
                        fontSize: r.wp(3.7),
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Divider(
                      color: AppColors.primary,
                      thickness: 1,
                    ),
                  ),
                ],
              ),

              SizedBox(height: r.hp(2)),

              SizedBox(
                width: double.infinity,
                height: r.hp(6.8),
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: FaIcon(
                    FontAwesomeIcons.google,
                    color: Colors.red,
                    size: r.wp(5),
                  ),
                  label: Text(
                    "Continue with Google",
                    style: TextStyle(
                      fontSize: r.wp(4),
                      color: AppColors.text,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(
                      color: AppColors.primary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(r.wp(4)),
                    ),
                  ),
                ),
              ),

             SizedBox(height: r.hp(2)),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(
                      fontSize: r.wp(3.8),
                    ),
                  ),
                  GestureDetector(
                    onTap: () { Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const RegisterScreen(),
    ),
  );},
                    child: Text(
                      "Create one",
                      style: TextStyle(
                        fontSize: r.wp(4),
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: r.hp(2)),
            ],
          ),
          
        ),
      ),
    ],
  ),
      ),),),
), );
  }
}