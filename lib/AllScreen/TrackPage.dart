import 'package:flutter/material.dart';

class Trackpage extends StatelessWidget {
  const Trackpage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8F0),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),

              // (Top bar removed as requested)
              const SizedBox(height: 20),

              // Main container with fixed alignment
              Material(
                elevation: 1,
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  width: screenWidth * 0.9,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Green circle with icon
                      Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 218, 255, 219),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.play_arrow_outlined, color: Color(0xFF2E7D32), size: 50),
                      ),
                      const SizedBox(height: 16),
                
                      // Large text
                      const Text(
                        'Ready to Track ',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                
                      // Subtitle text
                      const Text(
                      'Start a trip to earn points immediately',
                        style: TextStyle(fontSize: 14, color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                
                      // Centered button with icon + text
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.play_arrow, color: Colors.white),
                        label: const Text(
                          'Start Trip Tracking',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF267155),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              )
,
              const SizedBox(height: 20),
              const Text(
                'Selected Transport Mode ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // ✅ New horizontally scrollable reusable container section
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    ActivityCard(
                      icon: Icons.directions_bus,
                      title: 'Bus',
                      subtitle: '+50pts',
                    ),
                    ActivityCard(
                      icon: Icons.train,
                      title: 'Metro',
                      subtitle: '+50pts',
                    ),
                    ActivityCard(
                      icon: Icons.directions_car,
                      title: 'Car',
                      subtitle: '+50pts',
                    ),
                  ],
                ),
              ),

              // Two containers in a row with centered content
              const SizedBox(height: 20),

              // Small text for recent activities
              const Text(
                'Recent Activities',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // Three containers in a column with updated formatting
              Column(
                children: [
                  Container(
                    width: screenWidth * 0.9,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                        border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
  width: 48,
  height: 48,
  decoration: BoxDecoration(
    color: Color(0xFFE8F5E9), // light green background
    shape: BoxShape.circle,
      border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
  ),
  padding: const EdgeInsets.all(4), // padding inside the circle
  child: ClipRRect(
    borderRadius: BorderRadius.circular(24), // circle shape
    child: Image.asset(
      'assets/images/red retro bus.png', // your image path
      fit: BoxFit.cover,
    ),
  ),
),

                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Trip to City Center',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Bus 234 - 10:30 AM',
                                  style: TextStyle(fontSize: 12, color: Colors.black54),
                                ),
                              ],
                            ),
                          ],
                        ),
                        // Corrected alignment for the right-side elements
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFC8E6C9),
                                borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                              ),
                              child: const Text(
                                '+50pts',
                                style: TextStyle(
                                  color: Color(0xFF2E7D32),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '2 hours ago',
                              style: TextStyle(fontSize: 12, color: Colors.black54),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: screenWidth * 0.9,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                        border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
  width: 48,
  height: 48,
  decoration: BoxDecoration(
    color: Color(0xFFE8F5E9), // light green background
    shape: BoxShape.circle,
      border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
  ),
  padding: const EdgeInsets.all(4), // padding inside the circle
  child: ClipRRect(
    borderRadius: BorderRadius.circular(24), // circle shape
    child: Image.asset(
      'assets/images/twemoji--metro.png', // your image path
      fit: BoxFit.cover,
    ),
  ),
),

                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Trip to Airport',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Train - 03:00 PM',
                                  style: TextStyle(fontSize: 12, color: Colors.black54),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFC8E6C9),
                                borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                              ),
                              child: const Text(
                                '+50pts',
                                style: TextStyle(
                                  color: Color(0xFF2E7D32),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '2 hours ago',
                              style: TextStyle(fontSize: 12, color: Colors.black54),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: screenWidth * 0.9,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
  width: 48,
  height: 48,
  decoration:  BoxDecoration(
      border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
    color: Color(0xFFE8F5E9), // light green background
    shape: BoxShape.circle,
  ),
  padding: const EdgeInsets.all(8), // padding inside the circle
  child: ClipRRect(
    borderRadius: BorderRadius.circular(24), // circle shape
    child: Image.asset(
      'assets/images/auto rickshaw.png', // your image path
      fit: BoxFit.cover,
    ),
  ),
),

                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Trip to Market',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Bus 12 - 05:45 PM',
                                  style: TextStyle(fontSize: 12, color: Colors.black54),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                  border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                                color: const Color(0xFFC8E6C9),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                '+50pts',
                                style: TextStyle(
                                  color: Color(0xFF2E7D32),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '2 hours ago',
                              style: TextStyle(fontSize: 12, color: Colors.black54),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable ActivityCard widget (same file)
class ActivityCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ActivityCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
          border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.green),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
