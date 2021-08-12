class TriviaQuestion {
  String? category;
  String? type;
  String? difficulty;
  String? question;
  String? correct_answer;
  List<String>? incorrect_answers;

  TriviaQuestion({
    this.category,
    this.type,
    this.difficulty,
    this.question,
    this.correct_answer,
    this.incorrect_answers,
  });

  factory TriviaQuestion.fromJson(Map<String, dynamic> json) => TriviaQuestion(
        category: json['category'] as String?,
        type: json['type'] as String?,
        difficulty: json['difficulty'] as String?,
        question: json['question'] as String?,
        correct_answer: json['correct_answer'] as String?,
        incorrect_answers: (json['incorrect_answers'] as List<dynamic>?)
            ?.map((e) => e as String)
            .toList(),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'category': this.category,
        'type': this.type,
        'difficulty': this.difficulty,
        'question': this.question,
        'correct_answer': this.correct_answer,
        'incorrect_answers': this.incorrect_answers,
      };
}
