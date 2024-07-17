import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:timepasstrivia/constants/const.dart';
import 'package:timepasstrivia/ui/screens/home/home_viewmodel.dart';
import 'package:stacked/stacked.dart';

class HomeScreenView extends StatelessWidget {
  HomeScreenView({Key? key}) : super(key: key);

  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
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
            // if (model.isRewardedAdReady) {
            //   await analytics.setCurrentScreen(
            //     screenName: 'Rewarded Ad Screen',
            //     screenClassOverride: 'RewardedAdScreen',
            //   );
            //   await model.showRewardedVideoAd();
            // }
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
                        color: Theme.of(context).colorScheme.secondary,
                        // borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: DropdownButton<String>(
                        value: model.selectedDifficulty,
                        elevation: 2,
                        underline: SizedBox.shrink(),
                        dropdownColor: Theme.of(context).colorScheme.secondary,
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
              body: Column(
                children: [
                  Expanded(
                    child: GridView.builder(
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
                        return LayoutBuilder(builder: (context, constraints) {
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
                                      height: constraints.maxHeight / 3,
                                      width: constraints.maxWidth / 3,
                                      child: Image.asset(
                                        'assets/${model.categories.entries.elementAt(index).key}.png',
                                        color: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.color,
                                      ),
                                    ),
                                    SizedBox(
                                      height: constraints.maxHeight * 0.05,
                                    ),
                                    Text(
                                      AppConstants.unescape.convert(
                                        '$title',
                                      ),
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                constraints.maxHeight * 0.08,
                                          ),
                                    ),
                                  ],
                                ),
                              ), //just for testing, will fill with image later
                            ),
                          );
                        });
                      },
                    ),
                  ),
                  if (model.isBannerAdReady)
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        color: Colors.white,
                        width: model.bannerAd.size.width.toDouble(),
                        height: model.bannerAd.size.height.toDouble(),
                        child: AdWidget(ad: model.bannerAd),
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
