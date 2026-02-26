import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ESP32 Monitor',
      theme: AppTheme.lightTheme,
      home: const DashboardPage(),
    );
  }
}
