import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/images.dart';
import 'package:NG.APP.Property/screens/bottomNavigation/callUS.dart';
import 'package:NG.APP.Property/screens/bottomNavigation/dashBoard.dart';
import 'package:NG.APP.Property/screens/bottomNavigation/profile.dart';
import 'package:NG.APP.Property/screens/bottomNavigation/propertyView.dart';
import 'package:flutter/material.dart';

class NavDashboardScreen extends StatefulWidget {
  const NavDashboardScreen({super.key});

  @override
  State<NavDashboardScreen> createState() => _NavDashboardScreenState();
}

class _NavDashboardScreenState extends State<NavDashboardScreen> {
  int _currentIndex = 0;
  late final List<Widget> _screens;


  @override
  void initState() {
    super.initState();
    _screens = [
      Dashboard(),
      PropertyView(),
      CallUs(),
      Profile(),
    ];

  }

  static List<BottomNavigationBarItem> _navBarItems =[
    BottomNavigationBarItem(icon: Image.asset(AppImages.dashboardIcon, width: 24, height: 24, fit: BoxFit.cover, color: whiteColor,), label: "DashBoard"),
    BottomNavigationBarItem(icon: Image.asset(AppImages.homeIcon, width: 24, height: 24, fit: BoxFit.cover, color: whiteColor,), label: "Property"),
    BottomNavigationBarItem(icon: Icon(Icons.call), label: "Call Us"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundColor,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: primaryColor,
        fixedColor: whiteColor,
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.grey,
        items: _navBarItems,
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
