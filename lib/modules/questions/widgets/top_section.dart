import 'package:flutter/material.dart';

class QuestionsTopSection extends Container {
  QuestionsTopSection({
    super.key,
    required this.year,
    this.discipline,
  });
  final String year;
  final String? discipline;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BackButton(),
        Text(
          discipline == null
              ? 'Questões $year'
              : 'Questões $year · ${_disciplineName(discipline!)}',
          style: TextTheme.of(context).titleLarge,
        )
      ],
    );
  }

  String _disciplineName(String value) => switch (value) {
        'ciencias-humanas' => 'Ciências Humanas',
        'ciencias-natureza' => 'Ciências da Natureza',
        'linguagens' => 'Linguagens',
        'matematica' => 'Matemática',
        _ => value,
      };
}
