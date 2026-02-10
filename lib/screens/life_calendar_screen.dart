import 'package:flutter/material.dart';
import 'package:creative/widgets/life_weeks_grid.dart';

class LifeCalendarScreen extends StatelessWidget {
  const LifeCalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Life Calendar')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Life in Weeks',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Each box represents one week of a 90-year life.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            AspectRatio(
              aspectRatio: 1,
              child: LifeWeeksGrid(
                birthDate: DateTime.now().subtract(const Duration(days: 365 * 25)), // Assume 25 years old
              ),
            ),
          ],
        ),
      ),
    );
  }
}
