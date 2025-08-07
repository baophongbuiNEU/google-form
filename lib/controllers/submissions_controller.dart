import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_form/models/question.dart';

class Submission {
  final List<Question> responses;
  Submission({required this.responses});
}

final submissionsProvider =
    StateNotifierProvider<SubmissionsController, List<Submission>>(
      (ref) => SubmissionsController(),
    );

class SubmissionsController extends StateNotifier<List<Submission>> {
  SubmissionsController() : super([]);

  void addSubmission(List<Question> responses) {
    state = [
      ...state,
      Submission(
        responses: responses
            .map(
              (q) => Question(
                title: q.title,
                options: List<String>.from(q.options),
                required: q.required,
                answerIndex: q.answerIndex,
              ),
            )
            .toList(),
      ),
    ];
  }

  void removeSubmission(int index) {
    final newList = [...state];
    newList.removeAt(index);
    state = newList;
  }
}
