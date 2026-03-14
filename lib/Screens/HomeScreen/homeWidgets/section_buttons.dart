import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sss/AppRouters/app_routes.dart';
import 'package:sss/Screens/SignUpScreen/sign_up.dart';
import 'package:sss/Utiles/snackBar.dart';
import 'package:sss/main.dart';

class SectionButtons {
  Row sectionButtonWidget(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'For You',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: Text(
            'Explore',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ),

        GestureDetector(
          onTap: () async {
            await FirebaseAuth.instance.signOut();
            final prefs = await SharedPreferences.getInstance();
            await prefs.remove('uid');
            context.go(AppRoutes.signup);
            GlobalWidget().snackBarWidget('successfully Logged Out :::', context);
          },
          child: Icon(Icons.logout, color: Colors.red),
        ),
      ],
    );
  }
}
