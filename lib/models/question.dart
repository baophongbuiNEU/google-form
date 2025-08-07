enum QuestionType { shortAnswer, paragraph, multipleChoice }

class Question {
  String title;
  List<String> options;
  bool required;
  int? answerIndex; // chỉ số đáp án đúng, null nếu chưa chọn
  QuestionType type;

  Question({
    required this.title,
    required this.options,
    this.required = true,
    this.answerIndex,
    this.type = QuestionType.shortAnswer,
  });
}
