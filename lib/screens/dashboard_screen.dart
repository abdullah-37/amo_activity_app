import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/fasting_timer.dart';
import '../widgets/water_tracker.dart';
import '../widgets/daily_summary.dart';
import '../screens/water_tracker_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // Example values — replace with your real state/logic
  int waterIntake = 5; // glasses already consumed
  int waterGoal = 10;  // daily target

  void _onItemTapped(int index) {
    if (index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => WaterTrackerScreen(
            initialIntake: waterIntake,
            goal: waterGoal,
          ),
        ),
      );
      return; // Do not change tab index
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_drink),
            label: "Water",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: "Meal Plan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Center(
                child: Text(
                  "Dashboard",
                  style: GoogleFonts.josefinSans(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const FastingTimer(),
              const SizedBox(height: 20),
              // Small card widget for quick view
              WaterTracker(
                initialIntake: waterIntake,
                goal: waterGoal,
              ),
              const SizedBox(height: 20),
              const DailySummary(),
            ],
          ),
        ),
      ),
    );
  }
}
