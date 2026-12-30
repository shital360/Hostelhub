import 'package:material_ui/material_ui.dart';
import 'package:hostel_hub/pages/dashboard_screen.dart';
import 'package:hostel_hub/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const DashboardScreen(),
    );
  }
}