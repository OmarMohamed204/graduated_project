import 'package:flutter/material.dart';
import 'package:graduated_project/pages/before_after_section.dart';
import 'package:graduated_project/pages/headerForPages.dart';
import 'package:graduated_project/pages/profile.dart';
import 'package:graduated_project/pages/progress_timeline.dart';
import 'package:graduated_project/pages/report_info_card.dart';

class ReportDetailsScreen extends StatelessWidget {
  const ReportDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FF),

      body: SafeArea(
        child: SingleChildScrollView(

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderPage(
                
              icon_left: Icons.arrow_back,
              icon_right: Icons.person,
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

              const SizedBox(height: 20),

              const ReportInfoCard(),

              const SizedBox(height: 25),

              const BeforeAfterSection(),

              const SizedBox(height: 25),

              const ProgressTimeline(),
            ],
          ),
        ),
      ),
    );
  }
}
