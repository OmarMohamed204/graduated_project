import 'package:flutter/material.dart';
import 'package:graduated_project/pages/notifications.dart';
import 'package:graduated_project/pages/profile.dart';

class HeaderPage extends StatefulWidget {
  final Color primaryColor = Colors.green;

  final IconData icon_left;
  final IconData icon_right;
  final String title;
  final VoidCallback? onIconLeftPressed;
  final VoidCallback? onIconRightPressed;

  const HeaderPage({
    super.key,
    required this.icon_left,
    required this.icon_right,
    required this.title,
    required this.onIconLeftPressed,
    required this.onIconRightPressed,
  });

  @override
  State<HeaderPage> createState() => _HeaderPageState();
}

class _HeaderPageState extends State<HeaderPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              onPressed: widget.onIconLeftPressed,
              icon: Icon(widget.icon_left, color: Color(0xFF164B7A), size: 25),
            ),
          ),

          ShaderMask(
            shaderCallback: (bounds) {
              return const LinearGradient(
                colors: [
                  Color.fromARGB(255, 48, 59, 61),
                  Color.fromARGB(255, 53, 175, 92),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ).createShader(bounds);
            },
            child: Text(
              '◉ Better Together',
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              onPressed: widget.onIconRightPressed,
              icon: Icon(widget.icon_right, color: Color(0xFF164B7A), size: 25),
            ),
          ),
        ],
      ),
    );
  }
}
