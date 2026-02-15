import 'package:flutter/material.dart';

class LifeGridWidget extends StatelessWidget {
  final int weeks;
  final int passedWeeks;

  const LifeGridWidget({
    Key? key,
    this.weeks = 5200, // 100 years * 52 weeks
    this.passedWeeks = 1040, // 20 years * 52 weeks as dummy
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: weeks,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 52, // 52 weeks in a year
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: index < passedWeeks
                ? const Color(0xFF2979FF)
                : Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(1),
          ),
        );
      },
    );
  }
}
