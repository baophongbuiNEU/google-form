import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_form/controllers/form_controller.dart';
import 'package:google_form/models/question.dart';

final questionsProvider = StateNotifierProvider<FormController, List<Question>>(
  (ref) {
    return FormController();
  },
);
