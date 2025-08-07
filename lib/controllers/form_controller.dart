import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_form/models/question.dart';

class FormController extends StateNotifier<List<Question>> {
  FormController() : super([]);

  void updateType(int index, QuestionType type) {
    state[index].type = type;
    if (type == QuestionType.shortAnswer || type == QuestionType.paragraph) {
      state[index].options = [''];
      state[index].answerIndex = null;
    } else if (type == QuestionType.multipleChoice) {
      state[index].options = ['Option 1'];
      state[index].answerIndex = null;
    }
    state = [...state];
  }

  void updateAnswerIndex(int qIndex, int? answerIndex) {
    state[qIndex].answerIndex = answerIndex;
    state = [...state];
  }

  void addQuestion() {
    state = [
      ...state,
      Question(title: '', options: ['Option 1'], required: true),
    ];
  }

  void updateTitle(int index, String newTitle) {
    state[index].title = newTitle;
    state = [...state];
  }

  void addOption(int index, String option) {
    state[index].options.add(option);
    state = [...state];
  }

  void updateOption(int qIndex, int oIndex, String value) {
    state[qIndex].options[oIndex] = value;
    state = [...state];
  }

  void deleteQuestion(int index) {
    state.removeAt(index);
    state = [...state];
  }

  void deleteOption(int qIndex, int oIndex) {
    state[qIndex].options.removeAt(oIndex);
    state = [...state];
  }

  void clearAll() {
    state = [];
  }
}
