import 'trivia_question.dart';

class TriviaQuestionsResBody {
  int responseCode;
  List<TriviaQuestion> results;

  TriviaQuestionsResBody(this.responseCode, this.results);

  factory TriviaQuestionsResBody.fromJson(Map<String, dynamic> json) =>
      TriviaQuestionsResBody(
        json['response_code'] as int,
        (json['results'] as List<dynamic>)
            .map((e) => TriviaQuestion.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'response_code': this.responseCode,
        'results': this.results.map((e) => e.toJson()).toList(),
      };
}
