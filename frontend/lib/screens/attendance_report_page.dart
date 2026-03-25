import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AttendanceReportPage extends StatefulWidget {
  const AttendanceReportPage({super.key});

  @override
  State<AttendanceReportPage> createState() => _AttendanceReportPageState();
}

class _AttendanceReportPageState extends State<AttendanceReportPage> {

  List subjects = [];

  @override
  void initState() {
    super.initState();
    loadSubjects();
  }

  loadSubjects() async {
    final data = await ApiService.getSubjects();
    setState(() {
      subjects = data;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Subjects")),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, index) {

          final subject = subjects[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.book),
              title: Text(subject["name"]),
            ),
          );
        },
      ),
    );
  }
}