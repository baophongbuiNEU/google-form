import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_form/controllers/submissions_controller.dart';
import 'package:google_form/models/question.dart';

class ResponsesTab extends ConsumerWidget {
  const ResponsesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final submissions = ref.watch(submissionsProvider);
    final submissionsController = ref.read(submissionsProvider.notifier);

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: submissions.length,
      itemBuilder: (context, index) {
        final sub = submissions[index];
        return Dismissible(
          key: ValueKey('submission_$index'),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            color: Colors.red,
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            submissionsController.removeSubmission(index);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Submission deleted')));
          },
          child: ExpansionTile(
            title: Text('Submission #${index + 1}'),
            children: sub.responses.map((q) {
              if (q.type == QuestionType.multipleChoice) {
                const optionLabels = ['A', 'B', 'C', 'D'];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 16,
                        top: 8,
                        bottom: 4,
                      ),
                      child: Text(
                        q.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ...List.generate(
                      4,
                      (i) => Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: q.answerIndex == i
                              ? Colors.green.withOpacity(0.2)
                              : null,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: ListTile(
                          leading: Text(
                            '${optionLabels[i]}.',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: q.answerIndex == i
                                  ? Colors.green
                                  : Colors.black,
                              fontSize: 16,
                            ),
                          ),
                          title: Text(i < q.options.length ? q.options[i] : ''),
                          trailing: q.answerIndex == i
                              ? const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ],
                );
              } else if (q.type == QuestionType.shortAnswer ||
                  q.type == QuestionType.paragraph) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          (q.options.isNotEmpty ? q.options[0] : ''),
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            }).toList(),
          ),
        );
      },
    );
  }
}
