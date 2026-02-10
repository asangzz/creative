class Habit {
  final String id;
  final String name;
  final String icon; // emoji
  final List<DateTime> completions;
  final int intensity; // 0-4 for heatmap

  Habit({
    required this.id,
    required this.name,
    this.icon = '⭐',
    this.completions = const [],
    this.intensity = 1,
  });

  Map<DateTime, int> get completionMap {
    final map = <DateTime, int>{};
    for (var date in completions) {
      final day = DateTime(date.year, date.month, date.day);
      map[day] = intensity;
    }
    return map;
  }
}
