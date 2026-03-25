import 'package:flutter/material.dart';

class UploadAttendancePage extends StatelessWidget {

  const UploadAttendancePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Upload Attendance")),

      body: const Center(

        child: Text(
          "Upload Group Photo Here",
          style: TextStyle(fontSize:20),
        ),

      ),
    );
  }
}