import 'package:flutter/material.dart';
import 'package:creative/theme/app_theme.dart';
import 'package:creative/screens/habit_dashboard.dart';
import 'package:creative/screens/life_calendar_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CreativeApp());
}

class CreativeApp extends StatelessWidget {
  final ThemeData? theme;
  const CreativeApp({super.key, this.theme});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeGrid',
      debugShowCheckedModeBanner: false,
      theme: theme ?? AppTheme.darkTheme,
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({Key? key}) : super(key: key);

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HabitDashboard(),
    const LifeCalendarScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.black,
        selectedItemColor: Color(0xFF39D353),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Goals'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Life'),
        ],
      ),
    );
  }
}
