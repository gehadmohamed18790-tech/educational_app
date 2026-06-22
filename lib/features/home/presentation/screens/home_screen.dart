import 'package:educational_application/features/home/presentation/data/models/level_model.dart';
import 'package:flutter/material.dart';

import '../widgets/level_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

 
  final List<LevelModel> levels = [
    LevelModel(
      title: 'Primary Stage',
      icon: Icons.child_care,
      color: const Color(0xFF5D5FEF),
    ),
    LevelModel(
      title: 'Secondary Stage',
      icon: Icons.school,
      color: const Color(0xFFFF7A00),
    ),
    LevelModel(
      title: 'University Stage',
      icon: Icons.account_balance,
      color: const Color(0xFF27AE60),
    ),
  ];

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome,',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    Text(
                      'Gehad Mohamed',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey.shade200,
                  child: const Icon(Icons.person, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Educational Levels',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 16),
            for (var level in levels)
              LevelCard(
                level: level,
                onTap: () {
                  
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    
    final List<Widget> _screens = [
      _buildHomeContent(), 
      const Scaffold(body: Center(child: Text('My Courses Screen'))), 
      const Scaffold(body: Center(child: Text('Profile Screen'))),    
      const Scaffold(body: Center(child: Text('Settings Screen'))),   
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_currentIndex], // Switches content seamlessly without standard navigation push
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5D5FEF),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            activeIcon: Icon(Icons.book),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}