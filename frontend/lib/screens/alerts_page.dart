import 'package:flutter/material.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Alerts"),
      ),
      body: ListView(
        children: const [

          ListTile(
            leading: Icon(Icons.warning, color: Colors.red),
            title: Text("Student 21 attendance below 75%"),
          ),

          ListTile(
            leading: Icon(Icons.warning, color: Colors.red),
            title: Text("Student 45 attendance below 75%"),
          ),

        ],
      ),
    );
  }
}