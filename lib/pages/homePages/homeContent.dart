import 'package:flutter/material.dart';
import 'package:graduated_project/pages/homePages/custom_drawer.dart';
import 'package:graduated_project/pages/formalNotice.dart';
import 'package:graduated_project/pages/homePages/headerForMainPages.dart';
import 'package:graduated_project/pages/headerForPages.dart';
import 'package:graduated_project/pages/homePages/map_page.dart';
import 'package:graduated_project/pages/notifications.dart';
import 'package:graduated_project/pages/profile.dart';
import 'package:graduated_project/pages/homePages/report_pro_page.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomePageState();
}

class _HomePageState extends State<HomeContent> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final Color primaryColor = const Color(0xFF5835A5);
  final Color darkBlue = Color(0xFF164B7A);

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        key: _scaffoldKey,

        drawer: const CustomDrawer(),

        backgroundColor: Color.fromARGB(255, 255, 255, 255),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderMainPage(
                  icon_left: Icons.menu,
                  icon_right: Icons.person,
                  title: 'Local Community',
                  subTitle: 'Together for a Better Community',
                  image: 'assets/images/logo_only.png',
                  onIconLeftPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
                  },
                  onIconRightPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfilePage()),
                    );
                  },
                ),

                SizedBox(height: 5),

                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromARGB(255, 255, 255, 255),
                        Color.fromARGB(255, 255, 255, 255),
                        Color.fromARGB(255, 190, 217, 226),
                      ],
                      // stops: [0.0, 0.45, 1.0],
                    ),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                            ),
                            child: Text(
                              'Hello Omar 👋',
                              style: TextStyle(
                                color: darkBlue,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5.0,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 30,
                                  color: primaryColor,
                                ),

                                Text(
                                  'Beni Suef, Egypt',
                                  style: TextStyle(
                                    color: darkBlue,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.keyboard_arrow_down,
                                    size: 30,
                                    color: primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      Container(
                        width: 150,
                        height: 120,
                        decoration: BoxDecoration(),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: SizedBox(
                                  height: 78,
                                  width: double.infinity,
                                  child: CustomPaint(
                                    painter: _SkylinePainter(
                                      Color.fromARGB(88, 79, 123, 175),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                BuilderBarSearch(),

                SizedBox(height: 15),

                _HeroBanner(),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    children: [
                      const Text(
                        'NEARBY PROBLEMS',
                        style: TextStyle(
                          fontSize: 19,
                          letterSpacing: 1,
                          color: Color.fromARGB(255, 117, 116, 116),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Spacer(),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MapPage()),
                          );
                        },
                        child: Text(
                          'See map',
                          style: TextStyle(
                            color: Color(0xFF5835A5),
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Porblem Card
                StatisticsCard(
                  image: 'assets/images/garbage.jpeg',
                  title: 'Garbage',
                  howMiters: '500 m',
                  status: 'Under Reviwe',
                  colorStatus: const Color(0xFFE5F0FF),
                  textColorStatus: const Color(0xFF4285C5),
                ),

                StatisticsCard(
                  image: 'assets/images/sewageWater.jpg',
                  title: 'Sewage Water',
                  howMiters: '200 m',
                  status: 'In Progress',
                  colorStatus: const Color(0xFFFFF0D8),
                  textColorStatus: const Color(0xFFD99A35),
                ),

                StatisticsCard(
                  image: 'assets/images/poorPublicServices.jpg',
                  title: 'Poor public services',
                  howMiters: '400 m',
                  status: 'In Progress',
                  colorStatus: const Color(0xFFFFF0D8),
                  textColorStatus: const Color(0xFFD99A35),
                ),

                StatisticsCard(
                  image: 'assets/images/brokenLight.jpg',
                  title: 'broken Light',
                  howMiters: '30 m',
                  status: 'Resolved',
                  colorStatus: const Color(0xFFE0F5E9),
                  textColorStatus: const Color(0xFF3BA776),
                ),

                StatisticsCard(
                  image: 'assets/images/garbageCity.jpg',
                  title: 'Garbage City',
                  howMiters: '900 m',
                  status: 'Resolved',
                  colorStatus: const Color(0xFFE0F5E9),
                  textColorStatus: const Color(0xFF3BA776),
                ),

                SizedBox(height: 10),

                _TogetherStrip(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StatisticsCard extends StatefulWidget {
  final String image;
  final String title;
  final String howMiters;
  final String status;
  final Color colorStatus;
  final Color textColorStatus;

  const StatisticsCard({
    super.key,
    required this.image,
    required this.title,
    required this.howMiters,
    required this.status,
    required this.colorStatus,
    required this.textColorStatus,
  });

  @override
  State<StatisticsCard> createState() => _StatisticsCardState();
}

class _StatisticsCardState extends State<StatisticsCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Card(
        elevation: 2,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),

        child: Padding(
          padding: const EdgeInsetsGeometry.all(15),
          child: Row(
            children: [
              // Poroblem Image
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.asset(
                  widget.image,
                  height: 100,
                  width: 145,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),

              // problem Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.blue),

                        Text(widget.howMiters, style: TextStyle(fontSize: 16)),

                        Spacer(),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            color: widget.colorStatus,
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: Text(
                            widget.status,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: widget.textColorStatus,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Search
class BuilderBarSearch extends StatelessWidget {
  const BuilderBarSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: const Color(0xFFD6E7EF), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.blueGrey.withOpacity(0.08),
              blurRadius: 7,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: Color(0xFF164B7A), size: 30),
            SizedBox(width: 15),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for issues...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.blueGrey, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Hero Banner
class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 0),

      // clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0B57B8),
            Color.fromARGB(255, 14, 187, 196),
            Color.fromARGB(255, 23, 203, 89),
          ],
          // stops: [0.0, 0.45, 1.0],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331B5FBF),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),

      child: Stack(
        children: [
          // City skyline silhouette along the bottom.
          const Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                height: 78,
                width: double.infinity,
                child: CustomPaint(painter: _SkylinePainter(Color(0x59063D7A))),
              ),
            ),
          ),

          // Megaphone illustration (top right).
          const Positioned(right: -4, top: 4, child: _Megaphone(size: 92)),

          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'See a problem\nin your area?',
                  style: TextStyle(
                    fontSize: 27,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                const SizedBox(
                  width: 200,
                  child: Text(
                    "Let's make our community better together.",
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.3,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFEAF6FF),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                _ReportButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ReportProblem()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportButton extends StatelessWidget {
  final VoidCallback onTap;
  const _ReportButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(19),

      child: InkWell(
        borderRadius: BorderRadius.circular(19),
        onTap: onTap,
        child: Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 14),

          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.campaign, size: 22, color: Color(0xFF1467B5)),

              SizedBox(width: 8),

              Text(
                'Report a Problem',
                style: TextStyle(
                  fontSize: 17.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1467B5),
                ),
              ),

              SizedBox(width: 6),

              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: Color(0xFF1467B5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkylinePainter extends CustomPainter {
  final Color color;
  const _SkylinePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const heights = <double>[
      0.32,
      0.55,
      0.70,
      0.72,
      0.46,
      0.88,
      0.42,
      0.62,
      0.30,
    ];
    const widths = <double>[
      0.06,
      0.08,
      0.05,
      0.09,
      0.07,
      0.10,
      0.06,
      0.08,
      0.07,
    ];
    var x = size.width * 0.06;
    for (var i = 0; i < heights.length; i++) {
      final w = size.width * widths[i];
      final h = size.height * heights[i];
      canvas.drawRect(Rect.fromLTWH(x, size.height - h, w, h), paint);
      x += w + size.width * 0.022;
      if (x > size.width) break;
    }
  }

  @override
  bool shouldRepaint(covariant _SkylinePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _Megaphone extends StatelessWidget {
  final double size;
  const _Megaphone({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: size * 0.18,
            child: Transform.rotate(
              angle: -0.5,
              child: Row(
                children: [
                  _soundBar(size * 0.07),

                  SizedBox(width: size * 0.05),

                  _soundBar(size * 0.10),

                  SizedBox(width: size * 0.05),

                  _soundBar(size * 0.06),
                ],
              ),
            ),
          ),
          Positioned(
            right: -size * 0.10,
            bottom: 0,
            child: Transform.rotate(
              angle: -0.18,
              child: Icon(
                Icons.campaign_rounded,
                size: size,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _soundBar(double h) => Container(
    width: 3.5,
    height: h,
    decoration: BoxDecoration(
      color: const Color(0xCCFFFFFF),
      borderRadius: BorderRadius.circular(2),
    ),
  );
}

class _TogetherStrip extends StatelessWidget {
  const _TogetherStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      constraints: const BoxConstraints(minHeight: 68),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color.fromARGB(255, 206, 239, 218),
            Color.fromARGB(255, 207, 252, 242),
            Color.fromARGB(255, 146, 233, 217),
          ],
        ),
      ),

      child: Stack(
        children: [
          Positioned(
            right: 0,
            bottom: 0,
            child: SizedBox(
              width: 150,
              height: 52,
              child: CustomPaint(
                painter: _SkylinePainter(
                  const Color.fromARGB(255, 134, 207, 247),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.handshake, size: 34, color: Color(0xFF2F6FA8)),

                const SizedBox(width: 12),

                Container(width: 2, height: 34, color: Color(0xFF0B3A6B)),

                const SizedBox(width: 12),

                const Expanded(
                  child: Text(
                    'Together for a Better Community',
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.25,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0B3A6B),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
