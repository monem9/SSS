import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:sss/AppRouters/go_router.dart';
import 'package:sss/Screens/SignUpScreen/sign_up.dart';
import 'package:sss/Screens/homeScreen/home.dart';
import 'firebase_options.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  final String? userId;
  MyApp({super.key, this.userId});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
