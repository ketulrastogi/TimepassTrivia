import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:timepasstrivia/app/app.locator.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:timepasstrivia/constants/ad_helper.dart';
import 'package:timepasstrivia/constants/const.dart';
import 'package:timepasstrivia/ui/setup_snackbar_ui.dart';

import 'app/app.router.dart';

main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  setupLocator();
  setupSnackbarUi();
  MobileAds.instance.initialize().then((value) => print(value.isBlank));

  // final adHelper = AdHelper(initFuture);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Timepass Trivia',
      debugShowCheckedModeBanner: false,
      navigatorKey: StackedService.navigatorKey,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      theme: AppConstants.themeData,
    );
  }
}
