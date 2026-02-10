import 'package:flutter/material.dart';
import 'package:creative/theme/app_theme.dart';

class HeatmapGrid extends StatelessWidget {
  final Map<DateTime, int> datasets;
  final int daysToShow;

  const HeatmapGrid({
    Key? key,
    required this.datasets,
    this.daysToShow = 84, // 12 weeks
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Calculate the start date (12 weeks ago, aligned to start of week)
    final startDate = today.subtract(Duration(days: daysToShow - 1));

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7, // 7 days a week
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemCount: daysToShow,
      itemBuilder: (context, index) {
        final date = startDate.add(Duration(days: index));
        final dayOnly = DateTime(date.year, date.month, date.day);
        final level = datasets[dayOnly] ?? 0;

        return Container(
          decoration: BoxDecoration(
            color: AppTheme.heatmapGreens[level.clamp(0, 4)],
            borderRadius: BorderRadius.circular(2),
          ),
        );
      },
    );
  }
}
