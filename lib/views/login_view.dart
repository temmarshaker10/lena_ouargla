import 'package:flutter/material.dart';
import 'package:lena_ouargla/widgets/custom_text.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                text: "Welcome Back",
                fontsize: 25,
                color: Colors.white,
                isBold: true,
                font: "cairo",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
