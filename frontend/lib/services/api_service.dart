import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static String baseUrl = "http://127.0.0.1:8000";

  static Future<Map<String,dynamic>> login(String email,String password) async {

    final response = await http.post(
      Uri.parse("$baseUrl/teacher/login"),
      headers: {"Content-Type":"application/json"},
      body: jsonEncode({
        "email":email,
        "password":password
      })
    );

    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getSubjects() async {

    final response = await http.get(
      Uri.parse("$baseUrl/teacher/subjects")
    );

    return jsonDecode(response.body);
  }
}