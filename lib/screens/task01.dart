import 'package:coo/controllers/auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

Auth login = Auth();

bool isCurrectUser = false;
String result = '';
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class _LoginScreenState extends State<LoginScreen> {
  void checkUser() {
    setState(() {
      isCurrectUser = login.checkAuth(
        emailController.text,
        passwordController.text,
      );

      if (isCurrectUser) {
        result = "Successfully Login";
      } else {
        result = "Wrong Email Or Password !!!!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task01"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Enter Your Email",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),

              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  hintText: "Enter Your Password",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  checkUser();
                },
                child: Text("Login"),
              ),
              SizedBox(height: 20),
              Text("Result: $result", style: TextStyle(color: Colors.blue)),
            ],
          ),
        ),
      ),
    );
  }
}
