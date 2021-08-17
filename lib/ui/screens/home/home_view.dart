import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:timepasstrivia/constants/const.dart';
import 'package:timepasstrivia/ui/screens/home/home_viewmodel.dart';
import 'package:stacked/stacked.dart';

class HomeScreenView extends StatelessWidget {
  HomeScreenView({Key? key}) : super(key: key);

  static FirebaseAnalytics analytics = FirebaseAnalytics();
  static FirebaseAnalyticsObserver observer =
      FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeScreenViewModel>.reactive(
      viewModelBuilder: () => HomeScreenViewModel(),
      onDispose: (model) => model.bannerAd.dispose(),
      disposeViewModel: true,
      onModelReady: (model) async {
        await analytics.setCurrentScreen(
          screenName: 'Home Screen',
          screenClassOverride: 'HomeScreenView',
        );
        await model.initialise();
      },
      builder: (context, model, child) {
        return WillPopScope(
          onWillPop: () async {
            if (model.isRewardedAdReady) {
              await model.showRewardedVideoAd();
            }
            return await Future.value(true);
          },
          child: SafeArea(
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  'Timepass Trivia',
                  style: Theme.of(context).appBarTheme.titleTextStyle?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Container(
                      margin: EdgeInsets.all(8.0),
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      decoration: BoxDecoration(
                        color: Theme.of(context).accentColor,
                        // borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: DropdownButton<String>(
                        value: model.selectedDifficulty,
                        elevation: 2,
                        underline: SizedBox.shrink(),
                        dropdownColor: Theme.of(context).accentColor,
                        items: model.difficultyList.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: new Text(value),
                          );
                        }).toList(),
                        onChanged: (String? value) =>
                            model.updateDifficulty(value!),
                      ),
                    ),
                  ),
                ],
              ),
              body: Stack(
                children: [
                  GridView.builder(
                    itemCount: model.categories.keys.length,
                    padding: EdgeInsets.all(16.0),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      String title = model.categories.entries
                          .elementAt(index)
                          .value
                          .toString();
                      if (title.contains(':')) {
                        title = title.split(':').last.trim();
                      }
                      return MaterialButton(
                        // elevation: 0,
                        color: Theme.of(context).primaryColor,
                        onPressed: () async {
                          model.navigateToQuizScreen(
                              model.categories.entries.elementAt(index).key,
                              model.selectedDifficulty);
                        },
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Container(
                          padding: EdgeInsets.all(16.0),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 56.0,
                                  width: 56.0,
                                  child: Image.asset(
                                    'assets/${model.categories.entries.elementAt(index).key}.png',
                                    color: Theme.of(context)
                                        .textTheme
                                        .headline6
                                        ?.color,
                                  ),
                                ),
                                SizedBox(
                                  height: 16.0,
                                ),
                                Text(
                                  AppConstants.unescape.convert(
                                    '$title',
                                  ),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .subtitle1
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          ), //just for testing, will fill with image later
                        ),
                      );
                    },
                  ),
                  if (model.isBannerAdReady)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          color: Colors.white,
                          width: model.bannerAd.size.width.toDouble(),
                          height: model.bannerAd.size.height.toDouble(),
                          child: AdWidget(ad: model.bannerAd),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
