import 'dart:async';

import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/views/auth/welcome.dart';

class Splash_screen extends StatefulWidget {
  const Splash_screen({super.key});

  @override
  State<Splash_screen> createState() => _Splash_screenState();
}

class _Splash_screenState extends State<Splash_screen> {
  @override
  Widget build(BuildContext context) {
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => welcomepage()),
      );
    });
    return Scaffold(
      appBar: AppBar(backgroundColor: Appcolors.background),
      body: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.2),
          Image.asset("welcome.webp"),
          SizedBox(height: 20),
          Text(
            "Wellcome To Our E Commerce App",
            style: TextStyle(
              color: Color(0xFF1E40AF),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          CircularProgressIndicator(color: Appcolors.buttoncolor),
        ],
      ),
    );
  }
}
