import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sss/AppRouters/app_routes.dart';
import 'package:sss/Screens/homeScreen/home.dart';
import 'package:sss/Utiles/snackBar.dart';

class SignUpMethod {
  Future<void> saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('uid', userId);
  }

  Future<void> signUpMethod(
    String email, String password, BuildContext context) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      GlobalWidget().snackBarWidget('successfully Register :::', context);
      saveUserId(credential.user!.uid);
 context.go(AppRoutes.home);
  
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else {
        message = 'An error occurred. Please try again.';
      }
      GlobalWidget().snackBarWidget(message, context);
    }
  }
}
