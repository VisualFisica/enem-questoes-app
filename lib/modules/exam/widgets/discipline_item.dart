import 'package:flutter/material.dart';

class DisciplineItemWidget extends Card {
  const DisciplineItemWidget({
    super.key,
    required this.disciplineTitle,
    required this.onTap,
  });
  final String disciplineTitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(disciplineTitle),
            ],
          ),
        ),
      ),
    );
  }
}
