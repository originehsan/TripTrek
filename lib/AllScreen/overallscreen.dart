import 'package:flutter/material.dart';

import 'BottonNav.dart';

// Create a placeholder for the next screen
class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Next Screen')),
      body: const Center(child: Text('Welcome to the next screen!')),
    );
  }
}

class Overallscreen extends StatelessWidget {
  const Overallscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.2, 2],
            colors: [Color(0xFFB8DFD8), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 70),
              Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    color: Color(0xFF267155),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'TripTrek',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Smart Mobility for God’s Own Country',
                style: TextStyle(fontSize: 20, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              // **Change:** Replaced the Expanded widget with a Column to control spacing directly.
              Column(
                children: [
                  buildIconRow(
                    'assets/images/hugeicons--energy.png',
                    'Smart Assistant',
                    'AI learns your travel patterns',
                  ),
                  buildIconRow(
                    'assets/images/mynaui--location.png',
                    'Trip Tracking',
                    'Auto-track bus, metro & auto trips',
                  ),
                  buildIconRow(
                    'assets/images/mynaui--location.png',
                        'Earn Rewards',
                    'Points for every journey',
                  ),
                  buildIconRow(
                  'assets/images/Vector (1).png',
                    'Travel Insights',
                    'Analyze your mobility patterns',
                  ),
                ],
              ),
              // **Change:** This SizedBox now controls the exact distance from the icons to the button.
              const SizedBox(height: 30),
              // Button and text at the bottom
              SizedBox(
                width: screenWidth * 0.8,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>  Bottomnav(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF267155),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Start Your Journey',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Available in English and Tamil',
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildIconRow(String imagePath, String bigText, String smallText) {
    return Padding(
      padding: const EdgeInsets.only(left: 40, right: 20, top: 10, bottom: 10),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF267155), // Green circle background
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(4), // Space between border and image
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white, // White border
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  imagePath, // Image path passed as argument
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: 30),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bigText,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                smallText,
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
