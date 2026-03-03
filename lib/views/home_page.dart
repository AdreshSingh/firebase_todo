import 'package:firebase_todo/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final _authState = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App"), actions: [
        IconButton(onPressed: () {
          _authState.signOut();
        }, icon: const Icon(Icons.logout))
      ],),
      body: Scaffold(body: Center(child: Text("Welcome to Todo App"))),
    );
  }
}
