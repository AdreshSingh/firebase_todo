import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // ? connect with Firebase AUth
  final _auth = FirebaseAuth.instance;

  // ?? Watching user status changes
  // bool get isLoggedIn => _auth.state

  // ? Signup
  Future<User?> signUp(String email, String password) async {
    try {
      final creditional = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return creditional.user;
    } on FirebaseAuthException catch (e) {
      return throw (e.message.toString());
    }
  }

  //? SignIn
  Future<User?> signIn(String email, String password) async {
    try {
      final creditional = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return creditional.user;
    } on FirebaseAuthException catch (e) {
      return throw (e.message.toString());
    }
  }

  //? Signout
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // ? Stream for user auth changmenet
  Stream<User?> useState() {
    return _auth.authStateChanges();
  }
}
