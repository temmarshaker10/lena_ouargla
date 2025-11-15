import 'package:flutter/material.dart';
import 'package:lena_ouargla/core/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

enum AuthMode { login, signup }

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String? errorMessage;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  /// تحقق إذا المستخدم مسجل مسبقًا
  User? get currentUser => _authService.getCurrentUser();

  Future<void> login(BuildContext context) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.signIn(
        email: emailController.text,
        password: passwordController.text,
      );

      // نجاح تسجيل الدخول
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Login Success')));
      // هنا يمكن التوجيه للـ HomePage
    } on FirebaseAuthException catch (e) {
      errorMessage = e.message;
      if (errorMessage != null) {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Error'),
            content: Text(errorMessage!),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUp(BuildContext context) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.signUp(
        email: emailController.text,
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
        name: nameController.text,
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration Success')));
      // هنا يمكن التوجيه للـ HomePage بعد التسجيل
    } on FirebaseAuthException catch (e) {
      errorMessage = e.message;
      if (errorMessage != null) {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Error'),
            content: Text(errorMessage!),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
