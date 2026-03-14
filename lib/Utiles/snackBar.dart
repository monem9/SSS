import 'package:flutter/material.dart';

class GlobalWidget {
  void snackBarWidget(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.black,
      ),
    );
  }
}
