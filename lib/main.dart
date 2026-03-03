import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_todo/controllers/auth_controller.dart';
import 'package:firebase_todo/views/home_page.dart';
import 'package:firebase_todo/views/login_page.dart';
import 'package:firebase_todo/views/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: BindingsBuilder(() {
        Get.put(AuthController());
      }),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginPage()),
        GetPage(name: '/signup', page: () => SignupPage()),
        GetPage(name: '/home', page: () => HomePage()),
      ],
    );
  }
}
