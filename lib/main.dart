import 'package:flutter/material.dart';
import 'package:skillbridge/screens/homescreen.dart';
import 'package:skillbridge/screens/login.dart';
import 'package:skillbridge/screens/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),

      routes: {
        '/login':(context) => const LoginScreen(),
        '/home':(context) => const HomeScreen(),
      },
    );
  }
}