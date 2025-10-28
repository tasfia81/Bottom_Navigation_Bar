import 'package:bottomnavigationbar/screen/home_screen.dart';
import 'package:bottomnavigationbar/screen/screen_one.dart';
import 'package:bottomnavigationbar/screen/screen_three.dart';
import 'package:bottomnavigationbar/screen/screen_two.dart';
import 'package:flutter/material.dart';


class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;
  final List<Widget> _page=[
    const HomeScreen(),
    const ScreenOne(),
    const ScreenTwo(),
    const ScreenThree(),


  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _page[_currentIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index){
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          type: BottomNavigationBarType.fixed, // Item gula dekhanur jonno
          items: const[
            BottomNavigationBarItem(icon: Icon(Icons.wechat_rounded),label: 'Chats'),
            BottomNavigationBarItem(icon: Icon(Icons.web_stories),label: 'Stories'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications),label: 'Notifications'),
            BottomNavigationBarItem(icon: Icon(Icons.menu),label: 'Menu'),
          ],

        ),

      ),

    );
  }
}
