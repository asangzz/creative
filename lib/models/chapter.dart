import 'package:flutter/material.dart';

class Chapter {
  final String id;
  final String title;
  final String emoji;
  final DateTime startDate;
  final DateTime? endDate;
  final Color color;

  Chapter({
    required this.id,
    required this.title,
    required this.emoji,
    required this.startDate,
    this.endDate,
    this.color = Colors.blue,
  });
}
