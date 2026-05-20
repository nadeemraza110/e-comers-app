import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/crud/practice.dart';
import 'package:practiceapp/firebase_options.dart';
import 'package:practiceapp/practice/crud/data.fetch.dart';
import 'package:practiceapp/practice/crud/data_add.dart';
import 'package:practiceapp/views/screens/bottom_nav_screen.dart';
import 'package:practiceapp/views/screens/checkout_Screen.dart';
import 'package:practiceapp/views/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash_screen(),
    );
  }
}
