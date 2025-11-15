import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lena_ouargla/root_page.dart';
import 'package:lena_ouargla/views/home_view.dart';
import 'package:lena_ouargla/views/login_view.dart';
import 'package:lena_ouargla/views/signup_view.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'root',
      builder: (context, state) => const RootPage(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupView(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeView(),
    ),
  ],
);
