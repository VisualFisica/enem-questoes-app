import 'package:questoes_enem/models/questions.dart';

List<Question> filterQuestionsByDiscipline(
  List<Question> questions,
  String? discipline,
) {
  if (discipline == null) return questions;
  return questions
      .where((question) => question.discipline == discipline)
      .toList();
}
