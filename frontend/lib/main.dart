import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/dashboard_page.dart';
import 'screens/attendance_report_page.dart';
import 'screens/alerts_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "AI Attendance System",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => LoginPage(),
        "/dashboard": (context) => DashboardPage(),
        "/report": (context) => AttendanceReportPage(),
        "/alerts": (context) => AlertsPage(),
      },
    );
  }
}