import 'package:flutter/material.dart';
import 'package:graduated_project/pages/login.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  static const Color navy = Color(0xFF203747);
  static const Color green = Color(0xFF4C8D5F);
  static const Color cream = Color(0xFFFAF8F2);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 25),

              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: navy,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Icon(
                      Icons.location_city_rounded,
                      color: cream,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Text(
                      'Community Platform',
                      style: TextStyle(
                        color: navy,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              Container(
                width: double.infinity,
                height: size.height * 0.32,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7EDE5),
                  borderRadius: BorderRadius.circular(28),
                ),

                child: Stack(
                  children: [
                    Positioned(
                      top: 35,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 35,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),

                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: size.width * 0.35,
                      child: Container(
                        width: 32,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),

                    Positioned(
                      bottom: 55,
                      left: 0,
                      right: 0,
                      child: Transform.rotate(
                        angle: -0.18,
                        child: Container(
                          height: 24,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ),

                    const Positioned(
                      top: 48,
                      left: 55,
                      child: MapPin(
                        icon: Icons.delete_outline,
                        color: Colors.orange,
                      ),
                    ),

                    const Positioned(
                      top: 105,
                      left: 55,
                      child: MapPin(
                        icon: Icons.lightbulb_outline,
                        color: Colors.amber,
                      ),
                    ),

                    const Positioned(
                      bottom: 35,
                      left: 115,
                      child: MapPin(
                        icon: Icons.warning_amber_outlined,
                        color: Colors.redAccent,
                      ),
                    ),

                    Center(
                      child: Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          color: green,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: green.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),

                        child: const Icon(
                          Icons.location_on,
                          color: Colors.white,
                          size: 42,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 15,
                      right: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Row(
                          children: [
                            Icon(Icons.my_location, color: green, size: 16),

                            SizedBox(width: 5),

                            Text(
                              'Your community',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: navy,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Make your community\nA Better Place',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: ProblemCategory(
                      icon: Icons.delete_outline,
                      title: 'Garbage',
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: ProblemCategory(
                      icon: Icons.add_road,
                      title: 'Roads',
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: ProblemCategory(
                      icon: Icons.lightbulb_outline,
                      title: 'Lighting',
                    ),
                  ),
                ],
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 10),

                      Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Together for better community',
                style: TextStyle(color: Colors.black45, fontSize: 14),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class MapPin extends StatelessWidget {
  final IconData icon;
  final Color color;

  const MapPin({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 43,
      height: 74,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
        ],
      ),

      child: Icon(icon, color: color, size: 25),
    );
  }
}

class ProblemCategory extends StatelessWidget {
  final IconData icon;
  final String title;

  const ProblemCategory({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF4C8D5F), size: 27),

          const SizedBox(height: 7),

          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF203747),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
