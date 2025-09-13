import 'package:flutter/material.dart';
import 'package:triptrek/AllScreen/Home.dart';
import 'package:triptrek/AllScreen/TrackPage.dart';
import 'package:triptrek/AllScreen/profile.dart';
import 'package:triptrek/AllScreen/rewardpage.dart';
import 'package:triptrek/AllScreen/routes.dart';

class Bottomnav extends StatefulWidget {
  @override
  _BottomnavState createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    Trackpage(),
    RoutePage(),
    Rewardpage(),
    ProfilePage(),
  ];

  final List<String> _pageTitles = [
    'Home',
    'Track',
    'Route',
    'Reward',
    'Profile',
  ];

  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.location_on_outlined,  // Track
    Icons.alt_route_outlined,    // Route
    Icons.star_border_outlined,  // Reward
    Icons.person_outline,        // Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: List.generate(_pages.length, (index) {
          return BottomNavigationBarItem(
            icon: Icon(
              _icons[index],
              color: _selectedIndex == index
                  ? const Color(0xFF267155)
                  : Colors.black,
            ),
            label: _pageTitles[index],
          );
        }),
        selectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF267155),
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.normal,
          color: Colors.black,
        ),
        selectedItemColor: const Color(0xFF267155),
        unselectedItemColor: Colors.black,
        backgroundColor: Colors.grey[200],
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
