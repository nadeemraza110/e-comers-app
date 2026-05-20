import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/services/auth.dart';
import 'package:practiceapp/views/auth/login_screen.dart';
import 'package:practiceapp/views/auth/welcome.dart';

class signuppage extends StatefulWidget {
  const signuppage({super.key});

  @override
  State<signuppage> createState() => _signuppageState();
}

Auth auth = Auth();
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class _signuppageState extends State<signuppage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Text(
            "Create Account",
            style: TextStyle(
              color: Color(0xFF1E40AF),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            "Create an account so you can explore",
            style: TextStyle(color: Colors.black),
          ),
          Text("all the existing jobs"),
          Row(children: [Text("Enter your name")]),

          TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              hint: Text("Name"),
            ),
          ),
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
          Row(children: [Text("Enter your confirm password")]),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              hint: Text("Confirm Password"),
            ),
          ),
          SizedBox(height: 10),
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
              await auth.register(
                emailController.text,
                passwordController.text.trim(),
                
              );

              setState(() {
                emailController.clear();
                passwordController.clear();
              });
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => loginpage()),
              );
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Sign up seccesfully")));
            },
            child: Text(
              "Register",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

          Row(
            children: [
              Text("Already have an account?", textAlign: TextAlign.center),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => welcomepage()),
                  );
                },
                child: Text("Sign in"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
