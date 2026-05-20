import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/home_page.dart';
import 'package:practiceapp/services/auth.dart';
import 'package:practiceapp/views/auth/signup_screen.dart';
import 'package:practiceapp/views/screens/bottom_nav_screen.dart';
import 'package:practiceapp/views/screens/home_screen.dart';

class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

Auth auth = Auth();
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class _loginpageState extends State<loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Container(
        child: Column(
          children: [
            Text(
              "Login",
              style: TextStyle(
                color: Color(0xFF1E40AF),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            Text("Wellcome back you've"),
            Text("been missed!"),
            Row(children: [Text("Enter your email")]),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                hint: Text("Email"),
              ),
            ),
            Row(children: [Text("Enter your password")]),

            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                hint: Text("Password"),
              ),
            ),
            SizedBox(height: 7),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text("forget password?"),
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(500, 50),
                backgroundColor: const Color(0xFF1E40AF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(15),
                ),
              ),
              onPressed: () async {
                await auth.login(
                  emailController.text,
                  passwordController.text.trim(),
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNav()),
                );
              },
              child: Text(
                "Sign in",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Row(
              children: [
                Text("if you don't have an account?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => signuppage()),
                    );
                  },
                  child: Text("Sign up"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
