// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedRouterGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';

import '../models/trivia_question.dart';
import '../ui/screens/home/home_view.dart';
import '../ui/screens/quiz/quiz_view.dart';
import '../ui/screens/result/result_view.dart';

class Routes {
  static const String homeScreenView = '/';
  static const String quizScreenView = '/quiz-screen-view';
  static const String resultScreenView = '/result-screen-view';
  static const all = <String>{
    homeScreenView,
    quizScreenView,
    resultScreenView,
  };
}

class StackedRouter extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.homeScreenView, page: HomeScreenView),
    RouteDef(Routes.quizScreenView, page: QuizScreenView),
    RouteDef(Routes.resultScreenView, page: ResultScreenView),
  ];
  @override
  Map<Type, StackedRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, StackedRouteFactory>{
    HomeScreenView: (data) {
      var args = data.getArgs<HomeScreenViewArguments>(
        orElse: () => HomeScreenViewArguments(),
      );
      return MaterialPageRoute<dynamic>(
        builder: (context) => HomeScreenView(key: args.key),
        settings: data,
      );
    },
    QuizScreenView: (data) {
      var args = data.getArgs<QuizScreenViewArguments>(
        orElse: () => QuizScreenViewArguments(),
      );
      return MaterialPageRoute<dynamic>(
        builder: (context) => QuizScreenView(
          key: args.key,
          category: args.category,
          difficulty: args.difficulty,
        ),
        settings: data,
      );
    },
    ResultScreenView: (data) {
      var args = data.getArgs<ResultScreenViewArguments>(nullOk: false);
      return MaterialPageRoute<dynamic>(
        builder: (context) => ResultScreenView(
          key: args.key,
          questionList: args.questionList,
          selectedOptionList: args.selectedOptionList,
        ),
        settings: data,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// HomeScreenView arguments holder class
class HomeScreenViewArguments {
  final Key? key;
  HomeScreenViewArguments({this.key});
}

/// QuizScreenView arguments holder class
class QuizScreenViewArguments {
  final Key? key;
  final String? category;
  final String? difficulty;
  QuizScreenViewArguments({this.key, this.category, this.difficulty});
}

/// ResultScreenView arguments holder class
class ResultScreenViewArguments {
  final Key? key;
  final List<TriviaQuestion> questionList;
  final List<String?> selectedOptionList;
  ResultScreenViewArguments(
      {this.key, required this.questionList, required this.selectedOptionList});
}
