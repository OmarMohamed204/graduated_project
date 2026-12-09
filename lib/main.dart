import 'package:flutter/material.dart';
import 'package:graduated_project/pages/homePages/headerForMainPages.dart';
import 'package:graduated_project/pages/homePages/homepage.dart';
import 'package:graduated_project/pages/login.dart';
import 'package:graduated_project/pages/homePages/more_page.dart';
import 'package:graduated_project/pages/register.dart';
import 'package:graduated_project/pages/report_info_card.dart';
import 'package:graduated_project/pages/splachScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

