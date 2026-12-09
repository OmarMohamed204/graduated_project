import 'package:flutter/material.dart';
import 'package:graduated_project/pages/homePages/about.dart';
import 'package:graduated_project/pages/homePages/contactUs.dart';
import 'package:graduated_project/pages/homePages/homepage.dart';
import 'package:graduated_project/pages/login.dart';
import 'package:graduated_project/pages/notifications.dart';
import 'package:graduated_project/pages/profile.dart';
import 'package:graduated_project/pages/homePages/settings.dart';

class HeaderMainPage extends StatefulWidget {
  final Color primaryColor = Colors.green;
  static Color darkBlue = Color(0xFF164B7A);

  final IconData icon_left;
  final IconData icon_right;
  final String title;
  final String subTitle;
  final String image;
  final VoidCallback? onIconLeftPressed;
  final VoidCallback? onIconRightPressed;

  const HeaderMainPage({
    super.key,
    required this.icon_left,
    required this.icon_right,
    required this.title,
    required this.subTitle,
    required this.image,
    required this.onIconLeftPressed,
    required this.onIconRightPressed,
  });

  @override
  State<HeaderMainPage> createState() => _HeaderMainPageState();
}

class _HeaderMainPageState extends State<HeaderMainPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color.fromARGB(255, 255, 252, 252),
            child: IconButton(
              onPressed: widget.onIconLeftPressed,
              icon: Icon(widget.icon_left),
              color: Color(0xFF164B7A),
              iconSize: 28,
            ),
          ),

          SizedBox(width: 10),

          Image.asset(widget.image, width: 60, height: 50, fit: BoxFit.contain),

          Column(
            children: [
              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [
                      Color(0xFF164B7A),
                      Color.fromARGB(255, 46, 228, 128),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(bounds);
                },
                child: Text(
                  widget.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text(
                widget.subTitle,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 11,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),

          Spacer(),

          CircleAvatar(
            radius: 22,
            backgroundColor: const Color.fromARGB(255, 255, 252, 252),
            child: IconButton(
              onPressed: widget.onIconRightPressed,
              icon: Icon(widget.icon_right),
              color: Color(0xFF164B7A),
              iconSize: 28,
            ),
          ),
        ],
      ),
    );
  }
}
