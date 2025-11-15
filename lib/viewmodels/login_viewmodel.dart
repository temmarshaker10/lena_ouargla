// lib/viewmodels/login_view_model.dart
import 'package:flutter/material.dart';
import 'package:lena_ouargla/core/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  // Controllers صحيحة الأسماء
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// دالة تسجيل الدخول: ترجع true عند النجاح، false عند الفشل
  Future<bool> login() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // استدعاء AuthService وفق توقيعه (named parameters)
      await _authService.signIn(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      // خطأ معروف من Firebase
      _errorMessage = e.message ?? 'حدث خطأ أثناء تسجيل الدخول';
    } catch (e) {
      // أي خطأ آخر
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    return false;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
