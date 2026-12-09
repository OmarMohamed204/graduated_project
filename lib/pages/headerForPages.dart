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
    this.onIconRightPressed,
  });

  @override
  State<HeaderPage> createState() => _HeaderPageState();
}

class _HeaderPageState extends State<HeaderPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: widget.onIconLeftPressed,
              icon: Icon(widget.icon_left),
              color: const Color.fromARGB(255, 33, 210, 39),
              iconSize: 25,
            ),
          ),

          Text(
            widget.title,
            style: TextStyle(
              color: const Color.fromARGB(255, 33, 210, 39),
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: widget.onIconRightPressed,
              icon: Icon(widget.icon_right),
              color: const Color.fromARGB(255, 33, 210, 39),
              iconSize: 25,
            ),
          ),
        ],
      ),
    );
  }
}
