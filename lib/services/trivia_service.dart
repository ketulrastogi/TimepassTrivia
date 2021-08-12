import 'dart:convert';
import 'package:timepasstrivia/models/error.dart';
import 'package:http/http.dart' as http;
import 'package:timepasstrivia/models/api_res_error.dart';
import 'package:timepasstrivia/models/res.dart';
import 'package:timepasstrivia/models/trivia_questions_res_body.dart';

class TriviaService {
  static const String BASE_URL = 'https://opentdb.com/api.php?';

  List<String> get difficultyList => ['Easy', 'Medium', 'Hard'];

  Map<String, dynamic> get categories => {
        "9": "General Knowledge",
        "10": "Entertainment: Books",
        "11": "Entertainment: Film",
        "12": "Entertainment: Music",
        "13": "Entertainment: Musicals &amp; Theatres",
        "14": "Entertainment: Television",
        "15": "Entertainment: Video Games",
        "16": "Entertainment: Board Games",
        "17": "Science &amp; Nature",
        "18": "Science: Computers",
        "19": "Science: Mathematics",
        "20": "Mythology",
        "21": "Sports",
        "22": "Geography",
        "23": "History",
        "24": "Politics",
        "25": "Art",
        "26": "Celebrities",
        "27": "Animals",
        "28": "Vehicles",
        "29": "Entertainment: Comics",
        "30": "Science: Gadgets",
        "31": "Entertainment: Japanese Anime &amp; Manga",
        "32": "Entertainment: Cartoon & Animations"
      };

  Future<Res<TriviaQuestionsResBody?, ApiResError?>> fetchTriviaQuestions({
    int? numberOfQuestions,
    String? category,
    String? difficulty,
    String? questionType,
  }) async {
    String url = BASE_URL;
    if (numberOfQuestions != null) {
      url = url + 'amount=$numberOfQuestions';
    } else {
      url = url + 'amount=10';
    }

    if (category != null) {
      url = url + '&category=$category';
    } else {
      url = url + '&category=9';
    }

    if (difficulty != null) {
      url = url + '&difficulty=$difficulty';
    } else {
      url = url + '&difficulty=easy';
    }
    print('URl: $url');

    try {
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        var resBody = TriviaQuestionsResBody.fromJson(jsonDecode(res.body));
        return Res(resBody, null, true);
      } else {
        var errorBody = ApiResError.fromJson(jsonDecode(res.body));
        return Res(null, errorBody, false);
      }
    } catch (e) {
      var errorBody = ApiResError(error: Error(message: '$e'));
      return Res(null, errorBody, false);
    }
  }
}
