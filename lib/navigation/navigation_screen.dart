import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/Home/homepage1.dart';
import 'package:fooddeliveryapp/login/signin/login1.dart';
import 'package:fooddeliveryapp/onboarding_screens/onboarding_screens2.dart';
import 'package:fooddeliveryapp/onboarding_screens/onboarding_screens3.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = const [
    Homepage1(),
    Login1(),
    OnboardingScreens2(),
    OnboardingScreens3(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.compass_calibration, color: Colors.black),
            label: "Compass",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt, color: Colors.black),
            label: 'Receipt',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2, color: Colors.black),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
