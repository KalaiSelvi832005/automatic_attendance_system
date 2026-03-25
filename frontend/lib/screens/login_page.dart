import 'package:flutter/material.dart';
import '../services/api_service.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;
  bool showPassword = false;

  void login() async {

    setState(() {
      loading = true;
    });

    final response = await ApiService.login(
      emailController.text,
      passwordController.text,
    );

    print(response);

    setState(() {
      loading = false;
    });

    if (response["status"] == "success" || response["status"] == "true" ) {

      Navigator.pushReplacementNamed(context, "/dashboard");

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Login"))
      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff6a11cb),
              Color(0xff2575fc)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(

          child: SingleChildScrollView(

            child: Container(

              width: 360,
              padding: const EdgeInsets.all(30),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white30),
              ),

              child: Column(

                mainAxisSize: MainAxisSize.min,

                children: [

                  const Icon(
                    Icons.school,
                    size: 80,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "AI Attendance System",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  TextField(
                    controller: emailController,

                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.email,color: Colors.white),
                      labelText: "Email",
                      labelStyle: const TextStyle(color: Colors.white),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height:20),

                  TextField(
                    controller: passwordController,
                    obscureText: !showPassword,

                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock,color: Colors.white),
                      suffixIcon: IconButton(
                        icon: Icon(
                          showPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.white,
                        ),
                        onPressed: (){
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                      ),
                      labelText: "Password",
                      labelStyle: const TextStyle(color: Colors.white),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height:30),

                  SizedBox(

                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: loading ? null : login,

                      child: loading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : const Text(
                              "LOGIN",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height:20),

                  const Text(
                    "Smart AI Based Attendance",
                    style: TextStyle(color: Colors.white70),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}