import 'package:flutter/material.dart';
import 'package:graduated_project/pages/homePages/my_reports.dart';
import 'package:graduated_project/pages/notifications.dart';
import 'package:graduated_project/pages/profile.dart';
import 'package:graduated_project/pages/report_details_screen.dart';

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  static const Color primaryColor = Color(0xFF5835A5);
  static const Color backgroundColor = Color(0xFFFAF8FF);
  static const Color lightPurple = Color(0xFFF0E9FF);
  static const Color textColor = Color(0xFF25213A);

  // Show massage
  void showMassage(BuildContext context, String massage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(massage), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        showMassage(context, 'Notifications');

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => Notifications(),
                        //   ),
                        // );
                      },
                      icon: const Icon(
                        Icons.notifications_none,
                        color: primaryColor,
                        size: 25,
                      ),
                    ),
                  ),

                  Text(
                    '◉ Better Together',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfilePage(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.person_outlined,
                        color: primaryColor,
                        size: 25,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 17),

              Text(
                'More',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 17),

              // Profile Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7948E9), Color(0xFF5835A5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(27),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.20),
                      blurRadius: 10,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 34,
                          backgroundColor: Colors.white,

                          child: Text(
                            '0',
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Omar',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.white70,
                                    size: 17,
                                  ),

                                  SizedBox(width: 4),

                                  Text(
                                    'Beni Swif',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.20),
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(25),
                            ),
                          ),
                          child: const Text('Edit'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    Row(
                      children: [
                        Expanded(
                          child: StatisticsCard(
                            number: '12',
                            title: 'My Reports',
                          ),
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: StatisticsCard(
                            number: '5',
                            title: 'Confirmed',
                          ),
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: StatisticsCard(number: '7', title: 'Resolved'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15),

              Text(
                'MY ACTIVITY',
                style: TextStyle(
                  color: const Color.fromARGB(255, 131, 127, 127),
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              SmallCards(
                icon: Icons.note_alt_outlined,
                color: primaryColor,
                title: 'My Reports                ',
                subTitle: 'Track status until resolved',
                onIconPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyReports()),
                  );
                },
              ),

              SmallCards(
                icon: Icons.handshake_outlined,
                color: primaryColor,
                title: 'Problems | Confirmed',
                subTitle: '"I have the same problem"    ',
                onIconPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyReports()),
                  );
                },
              ),

              SmallCards(
                icon: Icons.check_circle_outline,
                color: const Color.fromARGB(255, 1, 125, 5),
                title: 'Resolved         ',
                subTitle: 'See the fix photos',
                onIconPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReportDetailsScreen(),
                    ),
                  );
                },
              ),

              SmallCards(
                icon: Icons.notifications_none,
                color: primaryColor,
                title: 'Notifications          ',
                subTitle: 'Updates on your reports',
                onIconPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Notifications()),
                  );
                },
              ),

              SizedBox(height: 15),

              Text(
                'SETTINGS',
                style: TextStyle(
                  color: const Color.fromARGB(255, 131, 127, 127),
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              SmallCards(
                icon: Icons.location_on_outlined,
                title: 'My Area',
                subTitle: 'Beni Suef  ',
                color: primaryColor,
              ),

              SmallCards(
                icon: Icons.language,
                title: 'Language  ',
                subTitle: 'العربية / English',
                color: primaryColor,
              ),

              SmallCards(
                icon: Icons.help_outline,
                title: 'Help & About',
                subTitle: 'about you           ',
                color: primaryColor,
              ),

              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20),
                ),

                child: Padding(
                  padding: EdgeInsetsGeometry.all(12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color.fromARGB(
                          255,
                          254,
                          205,
                          205,
                        ),
                        radius: 22,
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.logout_outlined, color: Colors.red),
                        ),
                      ),

                      SizedBox(width: 20),

                      Text(
                        'Log Out',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StatisticsCard extends StatelessWidget {
  final String number;
  final String title;

  const StatisticsCard({super.key, required this.number, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.17),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class SmallCards extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subTitle;
  final Color color;
  final VoidCallback? onIconPressed;

  const SmallCards({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.color,
    this.onIconPressed,
  });

  @override
  State<SmallCards> createState() => _SmallCardsState();
}

class _SmallCardsState extends State<SmallCards> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.17),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        children: [
          Card(
            elevation: 2,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(20),
            ),

            child: Padding(
              padding: EdgeInsetsGeometry.all(12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    child: Icon(widget.icon, color: widget.color),
                  ),

                  SizedBox(width: 20),

                  Column(
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          widget.title,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),

                      SizedBox(height: 3),

                      Text(widget.subTitle),
                    ],
                  ),

                  Spacer(),

                  IconButton(
                    onPressed: widget.onIconPressed,
                    icon: Icon(
                      Icons.chevron_right_outlined,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
