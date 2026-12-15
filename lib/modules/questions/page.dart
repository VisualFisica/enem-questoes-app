import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:questoes_enem/models/app_error.dart';
import 'package:questoes_enem/models/questions.dart';
import 'package:questoes_enem/modules/questions/filter_questions.dart';
import 'package:questoes_enem/modules/questions/widgets/question_item.dart';
import 'package:questoes_enem/modules/questions/controller.dart';
import 'package:questoes_enem/modules/questions/widgets/top_section.dart';

class QuestionsPage extends StatefulWidget {
  const QuestionsPage({
    super.key,
    required this.year,
    this.discipline,
  });
  final String year;
  final String? discipline;

  @override
  State<QuestionsPage> createState() => _QuestionsPageState();
}

class _QuestionsPageState extends State<QuestionsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Agora é seguro usar o context.read() aqui
      context.read<QuestionsController>().addScrollListener(widget.year);
    });
  }

  // @override
  // void dispose() {
  //   // Limpa o controlador de rolagem quando o widget for removido
  //   context.read<QuestionsController>().scrollController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuestionsTopSection(
              year: widget.year,
              discipline: widget.discipline,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: FutureBuilder(
                  future: context
                      .read<QuestionsController>()
                      .fetchQuestions(widget.year),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator.adaptive(),
                      );
                    }
                    if (snapshot.connectionState == ConnectionState.done) {
                      return snapshot.data!.fold((AppError error) {
                        return Center(
                          child: Text('${error.error?.message}'),
                        );
                      }, (Questions _) {
                        return ValueListenableBuilder(
                          valueListenable:
                              context.read<QuestionsController>().isLoading,
                          builder: (context, bool isLoading, child) =>
                              ValueListenableBuilder(
                            valueListenable: context
                                .read<QuestionsController>()
                                .allQuestions,
                            builder: (context, value, child) {
                              final controller =
                                  context.read<QuestionsController>();
                              final visibleQuestions =
                                  filterQuestionsByDiscipline(
                                value,
                                widget.discipline,
                              );
                              return ListView.builder(
                                controller: context
                                    .read<QuestionsController>()
                                    .scrollController,
                                itemCount: visibleQuestions.length + 1,
                                itemBuilder: (context, index) {
                                  if (index == visibleQuestions.length) {
                                    if (isLoading) {
                                      return const Center(
                                        child: CircularProgressIndicator
                                            .adaptive(),
                                      );
                                    }
                                    if (controller.hasMore) {
                                      final error = controller.loadError.value;
                                      if (error != null) {
                                        return Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                error.error?.message ??
                                                    'Não foi possível carregar mais questões.',
                                              ),
                                              TextButton(
                                                onPressed: () => controller
                                                    .loadNextPage(widget.year),
                                                child: const Text(
                                                    'TENTAR NOVAMENTE'),
                                              ),
                                            ],
                                          ),
                                        );
                                      }
                                      return Center(
                                        child: TextButton(
                                          onPressed: () => controller
                                              .loadNextPage(widget.year),
                                          child: const Text(
                                            'CARREGAR MAIS QUESTÕES',
                                          ),
                                        ),
                                      );
                                    }
                                    return const SizedBox.shrink();
                                  }
                                  return QuestionItemWidget(
                                    question: visibleQuestions[index],
                                  );
                                },
                              );
                            },
                          ),
                        );
                      });
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
