import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_form/controllers/question_controller.dart';
import 'package:google_form/models/question.dart';
import 'package:google_form/controllers/submissions_controller.dart';

class QuestionsTab extends ConsumerWidget {
  const QuestionsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = ref.watch(questionsProvider);
    final controller = ref.read(questionsProvider.notifier);

    final submissionsController = ref.read(submissionsProvider.notifier);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: controller.addQuestion,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final q = questions[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                initialValue: q.title,
                                decoration: const InputDecoration(
                                  hintText: 'Untitled Question',
                                ),
                                onChanged: (val) =>
                                    controller.updateTitle(index, val),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.image_outlined),
                            const SizedBox(width: 8),
                            DropdownButton<QuestionType>(
                              value: q.type,
                              items: const [
                                DropdownMenuItem(
                                  value: QuestionType.shortAnswer,
                                  child: Text('Short answer'),
                                ),
                                DropdownMenuItem(
                                  value: QuestionType.paragraph,
                                  child: Text('Paragraph'),
                                ),
                                DropdownMenuItem(
                                  value: QuestionType.multipleChoice,
                                  child: Text('Multiple choice'),
                                ),
                              ],
                              onChanged: (type) {
                                if (type != null)
                                  controller.updateType(index, type);
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (q.type == QuestionType.shortAnswer)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: TextFormField(
                              initialValue: q.options.isNotEmpty
                                  ? q.options[0]
                                  : '',
                              maxLines: 1,
                              decoration: const InputDecoration(
                                hintText: 'Short answer text',
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (val) {
                                if (q.options.isEmpty) {
                                  controller.addOption(index, val);
                                } else {
                                  controller.updateOption(index, 0, val);
                                }
                              },
                            ),
                          )
                        else if (q.type == QuestionType.paragraph)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: TextFormField(
                              initialValue: q.options.isNotEmpty
                                  ? q.options[0]
                                  : '',
                              maxLines: null,
                              minLines: 3,
                              decoration: const InputDecoration(
                                hintText: 'Long answer text',
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (val) {
                                if (q.options.isEmpty) {
                                  controller.addOption(index, val);
                                } else {
                                  controller.updateOption(index, 0, val);
                                }
                              },
                            ),
                          )
                        else if (q.type == QuestionType.multipleChoice)
                          Column(
                            children: [
                              for (
                                int oIndex = 0;
                                oIndex < q.options.length;
                                oIndex++
                              )
                                Row(
                                  children: [
                                    Radio<int>(
                                      value: oIndex,
                                      groupValue: q.answerIndex,
                                      onChanged: (val) {
                                        controller.updateAnswerIndex(
                                          index,
                                          val,
                                        );
                                      },
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: TextFormField(
                                        initialValue: q.options[oIndex],
                                        decoration: InputDecoration(
                                          hintText: 'Option ${oIndex + 1}',
                                        ),
                                        onChanged: (val) => controller
                                            .updateOption(index, oIndex, val),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.close, size: 18),
                                      onPressed: () => controller.deleteOption(
                                        index,
                                        oIndex,
                                      ),
                                    ),
                                  ],
                                ),
                              TextButton(
                                onPressed: () =>
                                    controller.addOption(index, ''),
                                child: const Text('Add option or add "Other"'),
                              ),
                            ],
                          ),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.copy),
                              onPressed: () => controller.addQuestion(),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => controller.deleteQuestion(index),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          questions.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16.0,
                    horizontal: 24.0,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        submissionsController.addSubmission(
                          List.from(questions),
                        );
                        controller.clearAll();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Submitted!')),
                        );
                      },
                      child: const Text('Submit'),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
