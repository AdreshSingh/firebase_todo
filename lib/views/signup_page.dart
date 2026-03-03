import 'package:firebase_todo/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _authState = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUp")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hint: Text("Email"),
                border: OutlineInputBorder(),
              ),
            ),

            TextButton(
              onPressed: () {
                Get.offAllNamed("/login");
              },
              child: Text("Have a account already?"),
            ),

            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                hint: Text("Password"),
                border: OutlineInputBorder(),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                _authState.signUp(
                  emailController.text.trim(),
                  passwordController.text.trim(),
                );
              },
              child: Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
