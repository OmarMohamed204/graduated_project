import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:graduated_project/pages/formalNotice.dart';
import 'package:graduated_project/pages/homePages/homeContent.dart';
import 'package:graduated_project/pages/homePages/map_page.dart';
import 'package:graduated_project/pages/homePages/more_page.dart';
import 'package:graduated_project/pages/homePages/my_reports.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Widget> pages = [
    HomeContent(),
    MyReports(),
    MapPage(),
    MorePage(),
  ];

  final Color primaryColor = const Color(0xFF5835A5);
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Color(0xFFFAF8FF),
        body: SafeArea(
          child: IndexedStack(index: selectedIndex, children: pages),
        ),

        // Bottom Navigation
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.grey.shade400, width: 1),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: selectedIndex,

            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },

            type: BottomNavigationBarType.shifting,
            backgroundColor: Colors.grey,
            selectedItemColor: primaryColor,
            unselectedItemColor: Colors.black,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            selectedFontSize: 15,
            unselectedFontSize: 12,

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home, size: 28),
                label: 'Home',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.assignment, size: 28),
                label: 'Reports',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.location_on, size: 28),
                label: 'Map',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view, size: 28),
                label: 'More',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
