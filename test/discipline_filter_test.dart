import 'package:flutter_test/flutter_test.dart';
import 'package:questoes_enem/models/questions.dart';
import 'package:questoes_enem/modules/questions/filter_questions.dart';

void main() {
  final questions = [
    Question(index: 1, discipline: 'linguagens'),
    Question(index: 2, discipline: 'matematica'),
    Question(index: 3, discipline: 'matematica'),
  ];

  test('returns only questions from the selected discipline', () {
    expect(
      filterQuestionsByDiscipline(questions, 'matematica'),
      [questions[1], questions[2]],
    );
  });

  test('keeps all questions when no discipline is selected', () {
    expect(filterQuestionsByDiscipline(questions, null), questions);
  });
}
