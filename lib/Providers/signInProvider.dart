import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sss/AppRouters/app_routes.dart';
import 'package:sss/Screens/homeScreen/home.dart';
import 'package:sss/Utiles/snackBar.dart';

class SignInMethods {
  Future<void> saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('uid', userId);
  }

  Future<void> loginMethod(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      GlobalWidget().snackBarWidget('successfully logged in :::', context);
      saveUserId(credential.user!.uid);
      context.go(AppRoutes.home);
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'invalid-credential') {
        message = 'The provided credential is malformed or has expired.';
      } else if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided for that user.';
      } else {
        message = 'An error occurred. Please try again.';
      }
      GlobalWidget().snackBarWidget(message, context);
    }
  }
}
