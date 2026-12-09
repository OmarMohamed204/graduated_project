import 'package:flutter/material.dart';
import 'package:graduated_project/pages/headerForPages.dart';
import 'package:graduated_project/pages/notifications.dart';
import 'package:graduated_project/pages/profile.dart';

class ReportProblem extends StatefulWidget {
  const ReportProblem({super.key});

  @override
  State<ReportProblem> createState() => _ReportProblemState();
}

class _ReportProblemState extends State<ReportProblem> {
  final Color primaryColor = const Color(0xFF673DE6);
  final Color backgroundColor = const Color(0xFFF7F3FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            HeaderPage(
              icon_left: Icons.arrow_back,
              icon_right: Icons.person_outline,
              title: '◉ Better Together',
              onIconLeftPressed: () {
                Navigator.pop(context);
              },
              onIconRightPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Header Icon
  Widget _headerIcon(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: () {},
        icon: Icon(icon),
        color: primaryColor,
        iconSize: 25,
      ),
      // Icon(icon, color: primaryColor, size: 27),
    );
  }
}
