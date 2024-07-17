// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedNavigatorGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/foundation.dart' as _i6;
import 'package:flutter/material.dart' as _i5;
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart' as _i1;
import 'package:stacked_services/stacked_services.dart' as _i8;
import 'package:timepasstrivia/models/trivia_question.dart' as _i7;
import 'package:timepasstrivia/ui/screens/home/home_view.dart' as _i2;
import 'package:timepasstrivia/ui/screens/quiz/quiz_view.dart' as _i3;
import 'package:timepasstrivia/ui/screens/result/result_view.dart' as _i4;

class Routes {
  static const homeScreenView = '/';

  static const quizScreenView = '/quiz-screen-view';

  static const resultScreenView = '/result-screen-view';

  static const all = <String>{
    homeScreenView,
    quizScreenView,
    resultScreenView,
  };
}

class StackedRouter extends _i1.RouterBase {
  final _routes = <_i1.RouteDef>[
    _i1.RouteDef(
      Routes.homeScreenView,
      page: _i2.HomeScreenView,
    ),
    _i1.RouteDef(
      Routes.quizScreenView,
      page: _i3.QuizScreenView,
    ),
    _i1.RouteDef(
      Routes.resultScreenView,
      page: _i4.ResultScreenView,
    ),
  ];

  final _pagesMap = <Type, _i1.StackedRouteFactory>{
    _i2.HomeScreenView: (data) {
      final args = data.getArgs<HomeScreenViewArguments>(
        orElse: () => const HomeScreenViewArguments(),
      );
      return _i5.MaterialPageRoute<dynamic>(
        builder: (context) => _i2.HomeScreenView(key: args.key),
        settings: data,
      );
    },
    _i3.QuizScreenView: (data) {
      final args = data.getArgs<QuizScreenViewArguments>(
        orElse: () => const QuizScreenViewArguments(),
      );
      return _i5.MaterialPageRoute<dynamic>(
        builder: (context) => _i3.QuizScreenView(
            key: args.key,
            category: args.category,
            difficulty: args.difficulty),
        settings: data,
      );
    },
    _i4.ResultScreenView: (data) {
      final args = data.getArgs<ResultScreenViewArguments>(nullOk: false);
      return _i5.MaterialPageRoute<dynamic>(
        builder: (context) => _i4.ResultScreenView(
            key: args.key,
            questionList: args.questionList,
            selectedOptionList: args.selectedOptionList),
        settings: data,
      );
    },
  };

  @override
  List<_i1.RouteDef> get routes => _routes;

  @override
  Map<Type, _i1.StackedRouteFactory> get pagesMap => _pagesMap;
}

class HomeScreenViewArguments {
  const HomeScreenViewArguments({this.key});

  final _i6.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant HomeScreenViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class QuizScreenViewArguments {
  const QuizScreenViewArguments({
    this.key,
    this.category,
    this.difficulty,
  });

  final _i6.Key? key;

  final String? category;

  final String? difficulty;

  @override
  String toString() {
    return '{"key": "$key", "category": "$category", "difficulty": "$difficulty"}';
  }

  @override
  bool operator ==(covariant QuizScreenViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.category == category &&
        other.difficulty == difficulty;
  }

  @override
  int get hashCode {
    return key.hashCode ^ category.hashCode ^ difficulty.hashCode;
  }
}

class ResultScreenViewArguments {
  const ResultScreenViewArguments({
    this.key,
    required this.questionList,
    required this.selectedOptionList,
  });

  final _i6.Key? key;

  final List<_i7.TriviaQuestion> questionList;

  final List<String?> selectedOptionList;

  @override
  String toString() {
    return '{"key": "$key", "questionList": "$questionList", "selectedOptionList": "$selectedOptionList"}';
  }

  @override
  bool operator ==(covariant ResultScreenViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.questionList == questionList &&
        other.selectedOptionList == selectedOptionList;
  }

  @override
  int get hashCode {
    return key.hashCode ^ questionList.hashCode ^ selectedOptionList.hashCode;
  }
}

extension NavigatorStateExtension on _i8.NavigationService {
  Future<dynamic> navigateToHomeScreenView({
    _i6.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.homeScreenView,
        arguments: HomeScreenViewArguments(key: key),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToQuizScreenView({
    _i6.Key? key,
    String? category,
    String? difficulty,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.quizScreenView,
        arguments: QuizScreenViewArguments(
            key: key, category: category, difficulty: difficulty),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToResultScreenView({
    _i6.Key? key,
    required List<_i7.TriviaQuestion> questionList,
    required List<String?> selectedOptionList,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.resultScreenView,
        arguments: ResultScreenViewArguments(
            key: key,
            questionList: questionList,
            selectedOptionList: selectedOptionList),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithHomeScreenView({
    _i6.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.homeScreenView,
        arguments: HomeScreenViewArguments(key: key),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithQuizScreenView({
    _i6.Key? key,
    String? category,
    String? difficulty,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.quizScreenView,
        arguments: QuizScreenViewArguments(
            key: key, category: category, difficulty: difficulty),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithResultScreenView({
    _i6.Key? key,
    required List<_i7.TriviaQuestion> questionList,
    required List<String?> selectedOptionList,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.resultScreenView,
        arguments: ResultScreenViewArguments(
            key: key,
            questionList: questionList,
            selectedOptionList: selectedOptionList),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }
}
