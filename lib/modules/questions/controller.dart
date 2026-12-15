import 'package:flutter/material.dart';
import 'package:questoes_enem/models/app_error.dart';
import 'package:questoes_enem/models/either.dart';
import 'package:questoes_enem/models/questions.dart';
import 'package:questoes_enem/modules/questions/repository.dart';
import 'package:questoes_enem/services/setup_locator.dart';

class QuestionsController with ChangeNotifier {
  final QuestionsRepository repository;
  QuestionsController({int initialOffset = 0})
      : repository = getIt<QuestionsRepository>(),
        offset = ValueNotifier(initialOffset);
  final ValueNotifier<List<Question>> allQuestions =
      ValueNotifier(<Question>[]);
  final ValueNotifier<int> offset;
  final ValueNotifier<bool> isLoading = ValueNotifier(false);
  final ValueNotifier<AppError?> loadError = ValueNotifier(null);
  final ScrollController scrollController = ScrollController();
  bool hasMore = true;

  void addScrollListener(String year) {
    scrollController.addListener(() async {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent &&
          hasMore &&
          !isLoading.value) {
        await loadNextPage(year);
      }
    });
  }

  Future<void> loadNextPage(String year) async {
    if (isLoading.value || !hasMore) return;

    isLoading.value = true;
    try {
      await fetchQuestions(year);
    } finally {
      isLoading.value = false;
      notifyListeners();
    }
  }

  Future<Either<AppError, Questions>> fetchQuestions(String year) async {
    final Either<AppError, Questions> result =
        await repository.fetchQuestions(year, offset: offset.value);
    result.fold((AppError error) {
      loadError.value = error;
      allQuestions.notifyListeners();
    }, (Questions questions) {
      loadError.value = null;
      final pageQuestions = questions.questions ?? <Question>[];
      final existingKeys = allQuestions.value.map(_questionKey).toSet();
      allQuestions.value = [
        ...allQuestions.value,
        ...pageQuestions.where(
          (question) => existingKeys.add(_questionKey(question)),
        ),
      ];
      allQuestions.notifyListeners();
      offset.value += questions.metadata?.limit ?? pageQuestions.length;
      hasMore = questions.metadata?.hasMore ?? pageQuestions.isNotEmpty;
      notifyListeners();
    });
    return result;
  }

  String _questionKey(Question question) =>
      '${question.index}:${question.discipline}:${question.language}';

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
