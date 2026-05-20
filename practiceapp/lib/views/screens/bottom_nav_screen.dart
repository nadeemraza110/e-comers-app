import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/views/screens/checkout_Screen.dart';
import 'package:practiceapp/views/screens/favorite_screen.dart';
import 'package:practiceapp/views/screens/home_screen.dart';
import 'package:practiceapp/views/screens/my_profile_screen.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late List<Widget> pages;

  late Home_Screen HomePage;
  late WatchPage favorite;
  late MyWidget chackoutScreen;
  late ProfileScreen profile_screen;

  int currentTabIndex = 0;

  @override
  void initState() {
    HomePage = Home_Screen();
    favorite = WatchPage();
    chackoutScreen = MyWidget();
    profile_screen = ProfileScreen();

    pages = [HomePage, favorite, chackoutScreen, profile_screen];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 70,
        backgroundColor: Colors.white,
        color: Appcolors.buttoncolor,
        animationDuration: Duration(microseconds: 500),
        onTap: (int index) {
          setState(() {
            currentTabIndex = index;
          });
        },
        items: [
          Icon(Icons.home, color: Colors.white, size: 34.0),
          Icon(Icons.post_add, color: Colors.white, size: 34.0),
          Icon(Icons.shopping_bag, color: Colors.white, size: 34.0),
          Icon(Icons.person, color: Colors.white, size: 34.0),
        ],
      ),
      body: pages[currentTabIndex],
    );
  }
}
