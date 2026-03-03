import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_todo/service/auth_service.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  final Rx<User?> firebaseUser = Rx(null);

  // ? SignUp
  Future<void> signUp(String email, String password) async {
    try {
      _authService.signUp(email, password);
      Get.offAllNamed("/home");
    } catch (e) {
      Get.snackbar("error", e.toString());
    }
  }

  // ? SignIn
  Future<void> signIn(String email, String password) async {
    try {
      _authService.signIn(email, password);
      Get.offAllNamed("/home");
    } catch (e) {
      Get.snackbar("error", e.toString());
    }
  }

  // ? SignOut
  Future<void> signOut() async {
    Get.offAllNamed("/login");
    await _authService.signOut();
  }
}
