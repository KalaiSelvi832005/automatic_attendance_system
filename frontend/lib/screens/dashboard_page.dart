import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});


  Widget dashboardCard(
      BuildContext context,
      IconData icon,
      String title,
      Color color,
      String route) {

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, route);
      },

      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.7), color],
          ),
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(icon,
                size: 50,
                color: Colors.white),

            const SizedBox(height: 10),

            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Dashboard"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,

          children: [

            dashboardCard(
                context,
                Icons.camera_alt,
                "Upload Attendance",
                Colors.blue,
                "/report"),

            dashboardCard(
                context,
                Icons.analytics,
                "Attendance Report",
                Colors.orange,
                "/report"),

            dashboardCard(
                context,
                Icons.warning,
                "Alerts",
                Colors.red,
                "/alerts"),

            dashboardCard(
                context,
                Icons.book,
                "Subjects",
                Colors.green,
                "/report"),
          ],
        ),
      ),
    );
  }
}