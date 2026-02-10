import 'package:flutter/material.dart';

class LifeWeeksGrid extends StatelessWidget {
  final DateTime birthDate;
  final int totalYears;

  const LifeWeeksGrid({
    Key? key,
    required this.birthDate,
    this.totalYears = 90,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final totalWeeks = totalYears * 52;
    final livedWeeks = now.difference(birthDate).inDays ~/ 7;

    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 52, // 52 weeks a year
        mainAxisSpacing: 1,
        crossAxisSpacing: 1,
      ),
      itemCount: totalWeeks,
      itemBuilder: (context, index) {
        final isLived = index < livedWeeks;
        return Container(
          decoration: BoxDecoration(
            color: isLived ? Colors.white : Colors.white10,
            borderRadius: BorderRadius.circular(0.5),
          ),
        );
      },
    );
  }
}
