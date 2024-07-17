import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:timepasstrivia/app/app.locator.dart';
import 'package:timepasstrivia/app/app.router.dart';
import 'package:timepasstrivia/constants/ad_helper.dart';
import 'package:timepasstrivia/constants/enums.dart';
import 'package:timepasstrivia/models/api_res_error.dart';
import 'package:timepasstrivia/models/res.dart';
import 'package:timepasstrivia/models/trivia_question.dart';
import 'package:timepasstrivia/models/trivia_questions_res_body.dart';
import 'package:timepasstrivia/services/trivia_service.dart';

class QuizScreenViewModel extends BaseViewModel {
  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer =
      FirebaseAnalyticsObserver(analytics: analytics);

  late BannerAd _bannerAd;
  BannerAd get bannerAd => _bannerAd;

  bool _isBannerAdReady = false;
  bool get isBannerAdReady => _isBannerAdReady;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  int? _noOfQuestions = 0;
  int? get noOfQuestions => _noOfQuestions;

  int _noOfCorrectAnswers = 0;
  int get noOfCorrectAnswers => _noOfCorrectAnswers;

  List<TriviaQuestion> _questionList = [];
  List<String> _options = [];

  List<TriviaQuestion> get questionList => _questionList;
  List<String> get options => _options;

  TriviaQuestion? _currentQuestion;
  TriviaQuestion? get currentQuestion => _currentQuestion;

  String? _selectedOption;
  String? get selectedOption => _selectedOption;

  List<String?> _selectedOptionList = [];
  List<String?> get selectedOptionList => _selectedOptionList;

  final TriviaService _triviaService = locator<TriviaService>();
  final NavigationService _navigationService = locator<NavigationService>();
  final SnackbarService _snackbarService = locator<SnackbarService>();

  double _timerWidgetWidth = 0;
  double _timerWidgetWidthByTen = 0;

  double get timerWidgetWidth => _timerWidgetWidth;
  double get timerWidgetWidthByTen => _timerWidgetWidthByTen;

  Timer? _timer;
  Timer? get timer => _timer;

  Timer? _adReloadTimer;
  Timer? get adReloadTimer => _adReloadTimer;

  initialise(String category, double width, String difficulty) async {
    _questionList = [];
    _selectedOptionList = [];
    _selectedOption = null;
    _currentQuestion = null;
    notifyListeners();
    setBusy(true);
    await initialiseAndLoadAds();
    await loadRewardedAd();
    await fetchTriviaQuestions(category, difficulty);
    Timer.periodic(Duration(seconds: 1), (adtimer) {
      _adReloadTimer = adtimer;
      notifyListeners();
      if (adtimer.tick == 21) {
        initialiseAndLoadAds();
      }
    });
    setTimerWidgetWidth(width);
    startTimer();
    setBusy(false);
  }

  late RewardedAd _rewardedAd;
  RewardedAd get rewardedAd => _rewardedAd;

  bool _isRewardedAdReady = false;
  bool get isRewardedAdReady => _isRewardedAdReady;

  int _rewardAmount = 0;
  int get rewardAmount => _rewardAmount;

  Future<void> loadRewardedAd() async {
    await RewardedAd.load(
      adUnitId: AdHelper.rewardedAdUnitId,
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          this._rewardedAd = ad;
          notifyListeners();
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              _isRewardedAdReady = false;
              ad.dispose();
              notifyListeners();
              loadRewardedAd();
            },
            onAdShowedFullScreenContent: (RewardedAd ad) =>
                print('$ad onAdShowedFullScreenContent.'),
            onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
              print('$ad onAdFailedToShowFullScreenContent: $error');
              ad.dispose();
            },
            onAdImpression: (RewardedAd ad) =>
                print('$ad impression occurred.'),
          );

          _isRewardedAdReady = true;
          print('Rewarded Ad Loaded');
        },
        onAdFailedToLoad: (err) {
          print('Failed to load a rewarded ad: ${err.message}');
          _isRewardedAdReady = false;
          notifyListeners();
        },
      ),
    );
  }

  showRewardedVideoAd() async {
    await _rewardedAd.show(onUserEarnedReward: (rewardedAd, rewardItem) {
      _rewardAmount = rewardItem.amount.toInt();
      print('Rewarded Amount: $_rewardAmount');
      notifyListeners();
    });
  }

  initialiseAndLoadAds() async {
    _bannerAd = BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      request: AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (_) {
          _isBannerAdReady = true;
          notifyListeners();
        },
        onAdFailedToLoad: (ad, err) {
          print('Failed to load a banner ad: ${err.message}');
          _isBannerAdReady = false;
          ad.dispose();
          notifyListeners();
        },
      ),
    );

    _bannerAd.load();
  }

  Future<void> fetchTriviaQuestions(String category, String difficulty) async {
    Res<TriviaQuestionsResBody?, ApiResError?> res = await _triviaService
        .fetchTriviaQuestions(category: category, difficulty: difficulty);
    // print('Response: ${res.isSuccess}');
    // print('Response: ${res.res?.toJson()}');
    print('Response: ${res.res?.results.length}');
    _noOfQuestions = res.res?.results.length ?? 0;
    if (res.isSuccess && _noOfQuestions != 0) {
      _isLoading = false;
      _questionList = res.res?.results ?? [];
      _questionList.shuffle();

      _options.shuffle();
      setCurrentQuestion();
      notifyListeners();
    } else {
      _snackbarService.showCustomSnackBar(
        message: 'An error occured while getting questions. Please try again.',
        variant: SnackbarType.redAndWhite,
        title: 'Error',
        duration: Duration(seconds: 3),
      );
      setBusy(false);
      _navigationService.clearStackAndShow(Routes.homeScreenView);
      // throw Exception(
      //     'An error occured while getting questions. Please try again.');
    }
  }

  setSelectedOption(String? value) {
    _selectedOption = value;
    notifyListeners();
  }

  setCurrentQuestion() {
    // if (_currentIndex < _noOfQuestions!) {
    _currentQuestion = _questionList.elementAt(_currentIndex);
    _options = [
      ..._currentQuestion?.incorrect_answers ?? [],
      _currentQuestion?.correct_answer ?? ''
    ];
    notifyListeners();
    // }
  }

  startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timer.tick == 30) {
        timer.cancel();

        if (_currentIndex < _noOfQuestions!) {
          nextQuestion();
        }
      }
      updateCountDownProgress(timer.tick);
    });
  }

  nextQuestion() {
    saveAnswer();
    _currentIndex++;
    if (_currentIndex < _noOfQuestions!) {
      setCurrentQuestion();
      startTimer();
    } else {
      calculateResult();
    }
    notifyListeners();
  }

  saveAnswer() {
    // if (_selectedOption == _currentQuestion?.correct_answer) {
    //   _noOfCorrectAnswers++;
    // }
    _timerWidgetWidth = 0;
    print('QuestionNo: $_currentIndex - SelectedOption: $_selectedOption}');
    _selectedOptionList.add(_selectedOption);
    _selectedOption = null;
    notifyListeners();
  }

  stopTimer() {
    _timer?.cancel();
    _currentIndex = 0;
    notifyListeners();
  }

  setTimerWidgetWidth(double value) {
    // print('Width: $value');
    _timerWidgetWidth = 0;
    _timerWidgetWidthByTen = value / 30;
    // print('Width: $value, WidthByTen: $_timerWidgetWidthByTen');
    notifyListeners();
  }

  updateCountDownProgress(int tick) {
    if (tick == 0) {
      _timerWidgetWidth = 0;
    }
    if (tick < 31) {
      _timerWidgetWidth += _timerWidgetWidthByTen;
    }
    // print('TimerWidgetWidth: $_timerWidgetWidth');
    notifyListeners();
  }

  calculateResult() async {
    saveAnswer();
    stopTimer();
    if (_isRewardedAdReady) {
      await analytics.setCurrentScreen(
        screenName: 'Home Screen',
        screenClassOverride: 'HomeScreenView',
      );
      await _rewardedAd.show(onUserEarnedReward: (rewardedAd, rewardItem) {
        _rewardAmount = rewardItem.amount.toInt();
        print('Rewarded Amount: $_rewardAmount');

        navigateToResultScreen();
        notifyListeners();
      });
    } else {
      navigateToResultScreen();
    }
  }

  navigateToResultScreen() {
    _navigationService.clearStackAndShow(
      Routes.resultScreenView,
      arguments: ResultScreenViewArguments(
        questionList: _questionList,
        selectedOptionList: _selectedOptionList,
      ),
    );
  }
}
