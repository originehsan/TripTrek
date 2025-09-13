// lib/onboarding_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Updated to use SVG image paths
  final List<Map<String, String>> _pages = [
    {
      'title': 'Explore the\ncity easily',
      'description': 'To your desire',
      'image': 'assets/images/Group 32.svg',
    },
    {
      'title': 'Reach the\nunknown spot',
      'description': 'To your destination',
      'image': 'assets/images/Group 33.svg',
    },
    {
      'title': 'Make connects with TripTrek',
      'description': 'To your dream trip',
      'image': 'assets/images/Group 34.svg',
    },
  ];

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      // Logic to navigate to the main app screen
      print('Navigation to main app screen');
      // Example: Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainAppScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    return Scaffold(
       backgroundColor: Colors.white, 
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: <Widget>[
            // Removed the Skip button from here
      
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildPageIndicator(),
                // The button at the bottom is now a black circle with a swipe icon
                GestureDetector(
                  onTap: _onNext,
                  child: Container(
                    alignment: Alignment.bottomRight,
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black, // Filled black circle
                    ),
                    child: const Icon(
                      Icons.swipe_right, // Swipe right icon
                      color: Colors.white, // White color for the icon
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(Map<String, String> pageData) {
    return Column(
       crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
         const SizedBox(height:90),
        SvgPicture.asset(

          alignment: Alignment.center,
          pageData['image']!,
          height: 250,
        ),
        const SizedBox(height:80),
        Text(
          textAlign: TextAlign.left,
          pageData['title']!,
          style: const TextStyle(
            fontFamily: "Gabarito",
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          pageData['description']!,
          textAlign: TextAlign.left,
          style: const TextStyle(
            fontFamily: "Gabarito",
            fontWeight: FontWeight.normal,
            fontSize: 24,
            color: Colors.black
          ),
        ),
      ],
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      children: List.generate(_pages.length, (index) {
        return Container(
          width: _currentPage == index ? 24 :  16 ,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: _currentPage == index ? Color(0xFFFF2B8761) :Color(0xFFFF9ECCB9),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}