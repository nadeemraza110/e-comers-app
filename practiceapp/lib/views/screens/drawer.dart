import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:practiceapp/views/auth/login_screen.dart';
import 'package:practiceapp/views/screens/home_screen.dart';
import 'package:practiceapp/views/screens/my_order_screen.dart';

class drawercostom extends StatefulWidget {
  const drawercostom({super.key});

  @override
  State<drawercostom> createState() => _drawercostomState();
}

class _drawercostomState extends State<drawercostom> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.all(20),
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("profile.jpg")),
                borderRadius: BorderRadius.circular(100),
                color: Colors.redAccent,
              ),
              height: 100,
              width: 100,
            ),
          ),
          Text(
            "Nadeem Raza",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text("Software Developer"),
          SizedBox(height: 10),
          Row(
            children: [
              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context, Home_Screen());
                    },
                    child: Row(
                      children: [
                        Icon(Icons.home),
                        Padding(padding: EdgeInsetsGeometry.all(15)),
                        Text("Home"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyOrderScreen()),
                  );
                },
                child: Row(
                  children: [
                    Icon(Icons.online_prediction_rounded),
                    Padding(padding: EdgeInsetsGeometry.all(15)),
                    Text("My orders"),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Icon(Icons.favorite),
                    Padding(padding: EdgeInsetsGeometry.all(15)),
                    Text("whitlist"),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Icon(Icons.settings),
                    Padding(padding: EdgeInsetsGeometry.all(15)),
                    Text("Settings"),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    FaIcon(FontAwesomeIcons.stop),
                    Padding(padding: EdgeInsetsGeometry.all(15)),
                    Text("About Us"),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => loginpage()),
                  );
                },
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    Padding(padding: EdgeInsetsGeometry.all(15)),
                    Text("LogOut"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
