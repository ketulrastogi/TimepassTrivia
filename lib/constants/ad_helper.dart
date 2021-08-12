import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdHelper {
  // final Future<InitializationStatus> initialisation;
  // AdHelper(this.initialisation);

  static final adMobAppIdAndroid = 'ca-app-pub-8811794994870209~4352477973';
  static final adMobAppIdIOS = 'ca-app-pub-8811794994870209~5994455027';
  static final adMobAppIdTest = 'ca-app-pub-3940256099942544~3347511713';

  // android-adq-banner
  static final adMobBannerAdUnitId = 'ca-app-pub-8811794994870209/4842049675';
  static final adMobBannerAdUnitIdTest =
      'ca-app-pub-3940256099942544/6300978111';

  Future<InitializationStatus> getAdInitialisationStatus() async {
    return await MobileAds.instance.initialize();
  }

  static String get bannerAdUnitId {
    if (!kReleaseMode) {
      return 'ca-app-pub-3940256099942544/6300978111';
    }
    if (Platform.isAndroid) {
      return 'ca-app-pub-8811794994870209/4842049675';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-8811794994870209/1515126290';
    } else {
      throw new UnsupportedError('Unsupported platform');
    }
  }

  static String get rewardedAdUnitId {
    if (!kReleaseMode) {
      return 'ca-app-pub-3940256099942544/5224354917';
    }
    if (Platform.isAndroid) {
      return "ca-app-pub-8811794994870209/8528005631";
    } else if (Platform.isIOS) {
      return "ca-app-pub-8811794994870209/1456444219";
    } else {
      throw new UnsupportedError("Unsupported platform");
    }
  }
}
