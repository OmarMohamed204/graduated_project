
import 'package:flutter/material.dart';

class Testing extends StatelessWidget {
  const Testing({super.key});

  static const Color primaryColor = Color(0xFF087A8C);
  static const Color darkBlue = Color(0xFF164B7A);
  static const Color greenColor = Color(0xFF18A88C);
  static const Color backgroundColor = Color(0xFFF5FAFD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 15),

                // HEADER
                _buildHeader(),

                const SizedBox(height: 35),

                // GREETING
                const Text(
                  'Hello, Omar 👋',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                    color: darkBlue,
                  ),
                ),

                const SizedBox(height: 10),

                // LOCATION
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: darkBlue,
                      size: 27,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'Beni Suef, Egypt',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: darkBlue,
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: darkBlue,
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // SEARCH BAR
                _buildSearchBar(),

                const SizedBox(height: 27),

                // REPORT BANNER
                _buildReportBanner(),

                const SizedBox(height: 35),

                // NEARBY PROBLEMS TITLE
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: darkBlue,
                      size: 30,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Nearby Problems',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: darkBlue,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: const Row(
                        children: [
                          Text(
                            'View Map',
                            style: TextStyle(
                              color: greenColor,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: greenColor,
                            size: 27,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // PROBLEM CARDS
                const ProblemCard(
                  image: 'assets/images/garbage.jpeg',
                  title: 'Garbage',
                  distance: '500 m away',
                  people: '27 people confirmed',
                  status: 'Under Review',
                  statusColor: Color(0xFFE3F1FF),
                  statusTextColor: Color(0xFF2875B8),
                  icon: Icons.delete,
                  iconColor: Color(0xFF087A8C),
                ),

                const SizedBox(height: 15),

                const ProblemCard(
                  image: 'assets/images/sewage.jpeg',
                  title: 'Sewage Water',
                  distance: '1.2 km away',
                  people: '18 people confirmed',
                  status: 'In Progress',
                  statusColor: Color(0xFFFFF0D7),
                  statusTextColor: Color(0xFFC18A20),
                  icon: Icons.water_drop,
                  iconColor: Color(0xFF2476B5),
                ),

                const SizedBox(height: 15),

                const ProblemCard(
                  image: 'assets/images/road.jpeg',
                  title: 'Road Hole',
                  distance: '1.5 km away',
                  people: '12 people confirmed',
                  status: 'Resolved',
                  statusColor: Color(0xFFDDF5ED),
                  statusTextColor: Color(0xFF159C7B),
                  icon: Icons.add_road,
                  iconColor: Color(0xFF2476B5),
                ),

                const SizedBox(height: 30),

                // BOTTOM COMMUNITY BANNER
                _buildCommunityBanner(),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(
          Icons.menu,
          color: darkBlue,
          size: 35,
        ),

        const SizedBox(width: 15),

        const Expanded(
          child: Row(
            children: [
              Icon(
                Icons.location_on,
                color: greenColor,
                size: 48,
              ),
              SizedBox(width: 5),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Local Community',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: darkBlue,
                      ),
                    ),
                    Text(
                      'Together for a Better Community',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9,
                        color: darkBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        Stack(
          children: [
            const Icon(
              Icons.notifications_none,
              size: 33,
              color: darkBlue,
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // SEARCH BAR
  Widget _buildSearchBar() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(
          color: const Color(0xFFD6E7EF),
          width: 1.5,
        ),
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
          Icon(
            Icons.search,
            color: darkBlue,
            size: 30,
          ),
          SizedBox(width: 15),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for issues...',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // REPORT BANNER
  Widget _buildReportBanner() {
    return Container(
      height: 265,
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2166AD),
            Color(0xFF16C6A7),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'See a problem\nin your area?',
            style: TextStyle(
              fontSize: 27,
              height: 1.2,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Let's make our community\nbetter together.",
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              height: 1.4,
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {
              // Navigate to Report Page
            },
            child: Container(
              height: 55,
              width: 235,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.campaign,
                    color: darkBlue,
                    size: 27,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Report a Problem',
                    style: TextStyle(
                      color: darkBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 5),
                  Icon(
                    Icons.chevron_right,
                    color: darkBlue,
                    size: 25,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // COMMUNITY BANNER
  Widget _buildCommunityBanner() {
    return Container(
      height: 110,
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFDDF4F0),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.handshake,
            color: Color(0xFF2476B5),
            size: 65,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Together for a Better Community',
              style: TextStyle(
                color: darkBlue,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Icon(
            Icons.location_city,
            color: greenColor,
            size: 45,
          ),
        ],
      ),
    );
  }
}

// PROBLEM CARD WIDGET

class ProblemCard extends StatelessWidget {
  final String image;
  final String title;
  final String distance;
  final String people;
  final String status;
  final Color statusColor;
  final Color statusTextColor;
  final IconData icon;
  final Color iconColor;

  const ProblemCard({
    super.key,
    required this.image,
    required this.title,
    required this.distance,
    required this.people,
    required this.status,
    required this.statusColor,
    required this.statusTextColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.blueGrey.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // PROBLEM IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              image,
              width: 115,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 115,
                  height: 110,
                  color: Colors.grey.shade200,
                  child: const Icon(
                    Icons.image_not_supported,
                    color: Colors.grey,
                    size: 35,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // PROBLEM INFORMATION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Icon(
                      icon,
                      color: iconColor,
                      size: 25,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF182747),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: Color(0xFF18A88C),
                      size: 19,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        distance,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF52647E),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(
                      Icons.groups,
                      color: Color(0xFF18A88C),
                      size: 19,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        people,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF52647E),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          // STATUS
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusTextColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              const Icon(
                Icons.chevron_right,
                color: Color(0xFF164B7A),
                size: 25,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
