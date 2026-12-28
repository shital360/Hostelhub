import 'package:flutter/material.dart';
import 'package:hostel_hub/pages/dashboard_screen.dart';


import 'pages/splash_screen.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
    );
  }
}