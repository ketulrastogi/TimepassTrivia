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

  initialise() async {
    await initialiseAndLoadAds();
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

  navigateToQuizScreen(String category) {
    _navigationService.clearStackAndShow(
      Routes.quizScreenView,
      arguments: QuizScreenViewArguments(
        category: category,
      ),
    );
  }
}
