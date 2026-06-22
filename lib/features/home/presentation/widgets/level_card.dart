import 'package:educational_application/features/home/presentation/data/models/level_model.dart';
import 'package:flutter/material.dart';

class LevelCard extends StatelessWidget {
  final LevelModel level;
  final VoidCallback onTap;

  const LevelCard({
    super.key,
    required this.level,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color: level.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Icon(level.icon, color: Colors.white, size: 28),
        title: Text(
          level.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
        onTap: onTap,
      ),
    );
  }
}