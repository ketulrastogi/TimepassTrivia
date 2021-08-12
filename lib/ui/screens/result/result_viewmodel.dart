import 'package:flutter/cupertino.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:timepasstrivia/app/app.locator.dart';
import 'package:timepasstrivia/app/app.router.dart';
import 'package:timepasstrivia/constants/ad_helper.dart';
import 'package:timepasstrivia/models/trivia_question.dart';

class ResultScreenViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();

  List<Object> _listWithAds = [];
  List<Object> get listWithAds => _listWithAds;

  List<TriviaQuestion> _questionList = [];
  List<TriviaQuestion> get questionList => _questionList;

  List<String?> _selectedOptionList = [];
  List<String?> get selectedOptionList => _selectedOptionList;

  int _correctAnswers = 0;
  int get correctAnswers => _correctAnswers;

  String? _resultText;
  String? get resultText => _resultText;

  initialise(List<TriviaQuestion> questionList,
      List<String?> selectedOptionList) async {
    setBusy(true);
    // await loadRewardedAd();
    _questionList = questionList;
    _selectedOptionList = selectedOptionList;
    for (int i = 0; i < _questionList.length; i++) {
      if (_questionList[i].correct_answer == _selectedOptionList[i]) {
        _correctAnswers++;
      }
    }
    if (_correctAnswers > 7) {
      _resultText = 'good';
    } else if (_correctAnswers > 4) {
      _resultText = 'average';
    } else {
      _resultText = 'bad';
    }
    _listWithAds.addAll(questionList);
    notifyListeners();
    await Future.delayed(Duration(seconds: 1));
    for (int i = 0; i < questionList.length; i += 4) {
      _selectedOptionList.insert(i, '');
      _listWithAds.insert(
          i,
          BannerAd(
            adUnitId: AdHelper.bannerAdUnitId,
            request: AdRequest(),
            size: AdSize.banner,
            listener: BannerAdListener(
              onAdLoaded: (_) {
                // _isBannerAdReady = true;
                // notifyListeners();
              },
              onAdFailedToLoad: (ad, err) {
                print('Failed to load a banner ad: ${err.message}');
                // _isBannerAdReady = false;
                ad.dispose();
                // notifyListeners();
              },
            ),
          )..load());

      notifyListeners();

      print('ListWithAds Length: ${_listWithAds.length}');
    }

    setBusy(false);
  }

  navigateToHomeScreen() {
    _navigationService.clearStackAndShow(Routes.homeScreenView);
  }
}
