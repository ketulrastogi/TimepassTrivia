import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:timepasstrivia/app/app.locator.dart';
import 'package:timepasstrivia/app/app.router.dart';
import 'package:timepasstrivia/constants/ad_helper.dart';
import 'package:timepasstrivia/services/trivia_service.dart';

class HomeScreenViewModel extends BaseViewModel {
  final TriviaService _triviaService = locator<TriviaService>();
  final NavigationService _navigationService = locator<NavigationService>();
  late BannerAd _bannerAd;
  BannerAd get bannerAd => _bannerAd;

  bool _isBannerAdReady = false;
  bool get isBannerAdReady => _isBannerAdReady;

  Map<String, dynamic> _categories = {};
  Map<String, dynamic> get categories => _categories;

  List<String> _difficultyList = [];
  List<String> get difficultyList => _difficultyList;

  late String _selectedDifficulty = 'easy';
  String get selectedDifficulty => _selectedDifficulty;

  late RewardedAd _rewardedAd;
  RewardedAd get rewardedAd => _rewardedAd;

  bool _isRewardedAdReady = false;
  bool get isRewardedAdReady => _isRewardedAdReady;

  int _rewardAmount = 0;
  int get rewardAmount => _rewardAmount;

  initialise() async {
    await initialiseAndLoadAds();
    // await loadRewardedAd();
    fetchCategories();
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

  fetchCategories() {
    _categories = _triviaService.categories;
    _difficultyList = _triviaService.difficultyList;
    _selectedDifficulty = _triviaService.difficultyList.elementAt(0);
    notifyListeners();
  }

  updateDifficulty(String value) {
    _selectedDifficulty = value;
    notifyListeners();
  }

  navigateToQuizScreen(String category, String? difficulty) {
    _navigationService.clearStackAndShow(
      Routes.quizScreenView,
      arguments: QuizScreenViewArguments(
        category: category,
        difficulty: difficulty!.toLowerCase(),
      ),
    );
  }
}
