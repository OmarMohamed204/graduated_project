import 'package:flutter/material.dart';
import 'package:graduated_project/pages/notifications.dart';
import 'package:graduated_project/pages/profile.dart';

class MyReports extends StatefulWidget {
  const MyReports({super.key});

  @override
  State<MyReports> createState() => _MyReportsState();
}

class _MyReportsState extends State<MyReports> {
  int selectedTab = 0;

  final Color primaryColor = const Color(0xFF673DE6);
  final Color backgroundColor = const Color(0xFFF7F3FF);

  final List<Map<String, dynamic>> reports = [
    {
      'title': 'Garbage by the school',
      'image': 'assets/images/garbage.jpeg',
      'number': '#1024',
      'category': 'Garbage',
      'status': 'Resolved',
      'confirmed': 27,
    },
    {
      'title': 'Water leak in the street',
      'image': 'assets/images/poorPublicServices.jpg',
      'number': '#1031',
      'category': 'Water',
      'status': 'In Progress',
      'confirmed': 6,
    },
    {
      'title': 'Street light not working',
      'image': 'assets/images/brokenLight.jpg',
      'number': '#1019',
      'category': 'Light',
      'status': 'Assigned',
      'confirmed': 9,
    },
    {
      'title': 'Pothole near the market',
      'image': 'assets/images/garbage.jpeg',
      'number': '#0998',
      'category': 'Pothole',
      'status': 'Under Review',
      'confirmed': 12,
    },
    {
      'title': 'Overflowing bin',
      'image': 'assets/images/garbage.jpeg',
      'number': '#0971',
      'category': 'Garbage',
      'status': 'Submitted',
      'confirmed': 2,
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'Resolved':
        return const Color(0xFF3BA776);
      case 'In Progress':
        return const Color(0xFFD99A35);
      case 'Assigned':
        return const Color(0xFF7952C7);
      case 'Under Review':
        return const Color(0xFF4285C5);
      default:
        return const Color(0xFF7952C7);
    }
  }

  Color getStatusBackground(String status) {
    switch (status) {
      case 'Resolved':
        return const Color(0xFFE0F5E9);
      case 'In Progress':
        return const Color(0xFFFFF0D8);
      case 'Assigned':
        return const Color(0xFFF0E8FF);
      case 'Under Review':
        return const Color(0xFFE5F0FF);
      default:
        return const Color(0xFFF0E8FF);
    }
  }

  List<Map<String, dynamic>> get filteredReports {
    if (selectedTab == 0) {
      return reports;
    }

    if (selectedTab == 1) {
      return reports.where((report) => report['status'] != 'Resolved').toList();
    }

    return reports.where((report) => report['status'] == 'Resolved').toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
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
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Notifications(),
                          ),
                        );
                      },
                      icon: Icon(Icons.notifications_none),
                      color: primaryColor,
                      iconSize: 25,
                    ),
                  ),

                  Text(
                    '• Better Together',
                    style: TextStyle(
                      color: primaryColor,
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
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfilePage(),
                          ),
                        );
                      },
                      icon: Icon(Icons.person),
                      color: primaryColor,
                      iconSize: 25,
                    ),
                  ),
                ],
              ),
            ),

            // Page Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'My Reports',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tabs
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFFEDE6F8),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Row(
                children: [
                  _buildTab('All', 0),
                  _buildTab('Active', 1),
                  _buildTab('Resolved', 2),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Reports List
            Expanded(
              child: filteredReports.isEmpty
                  ? const Center(
                      child: Text(
                        'No reports found',
                        style: TextStyle(fontSize: 17, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: filteredReports.length,
                      itemBuilder: (context, index) {
                        final report = filteredReports[index];

                        return _buildReportCard(report);
                      },
                    ),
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
      child: Icon(icon, color: primaryColor, size: 27),
    );
  }

  // Tabs
  Widget _buildTab(String title, int index) {
    bool isSelected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey[700],
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  // Report Card
  Widget _buildReportCard(Map<String, dynamic> report) {
    String status = report['status'];

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(27),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Illustration
          Container(
            width: 120,
            height: 105,

            decoration: BoxDecoration(borderRadius: BorderRadius.circular(22)),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),

              child: Image.asset(
                report['image'],
                width: 120,
                height: 105,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 17),

          // Report Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report['title'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Report ${report['number']} · ${report['category']}',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),

                const SizedBox(height: 12),

                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 5,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: getStatusBackground(status),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: getStatusColor(status),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Text(
                      '${report['confirmed']} confirmed',
                      style: TextStyle(color: Colors.grey[500], fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
