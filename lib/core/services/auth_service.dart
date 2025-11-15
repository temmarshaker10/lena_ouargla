import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// login methode
  Future<User> signIn({required String email, required String password}) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      // Re-throwing the mistakes so he can deal with them ViewModel
      throw FirebaseAuthException(code: e.code, message: e.message);
    }
  }

  /// registration an new user
  Future<User> signUp({
    required String email,
    required String password,
    required String confirmPassword,
    required String name,
  }) async {
    // check if the passwords is the same
    if (password != confirmPassword) {
      throw FirebaseAuthException(
        code: 'password-mismatch',
        message: 'Passwords do not match.',
      );
    }

    // check the email by using the regex library
    if (!RegExp(r"^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$").hasMatch(email)) {
      throw FirebaseAuthException(
        code: 'invalid-email-format',
        message: 'Invalid email format.',
      );
    }

    try {
      // create user in Firebase Authentication
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // add the data of user in Firestore
      await _firestore.collection('users').doc(credential.user!.uid).set({
        'email': email.trim(),
        'name': name.trim(),
      });

      return credential.user!;
    } on FirebaseAuthException catch (e) {
      // Re-throwing the mistakes to fixed by ViewModel
      throw FirebaseAuthException(code: e.code, message: e.message);
    }
  }

  /// sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// get the currnt user
  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
