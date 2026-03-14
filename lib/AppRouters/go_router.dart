import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sss/Screens/HomeScreen/home.dart';
import 'package:sss/Screens/LogInScreen/login.dart';
import 'package:sss/Screens/SignUpScreen/sign_up.dart';

final GoRouter router = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const WelcomeScreen(),
    ),

    GoRoute(path: '/signin', builder: (context, state) => const LoginScreen()),

    GoRoute(path: '/home', builder: (context, state) => HomeScreen()),
  ],
);
