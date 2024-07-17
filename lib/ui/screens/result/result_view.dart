import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:stacked/stacked.dart';
import 'package:timepasstrivia/constants/ad_helper.dart';
import 'package:timepasstrivia/constants/const.dart';
import 'package:timepasstrivia/models/trivia_question.dart';
import 'package:timepasstrivia/ui/screens/result/result_viewmodel.dart';

class ResultScreenView extends StatelessWidget {
  final List<TriviaQuestion> questionList;
  final List<String?> selectedOptionList;
  ResultScreenView(
      {Key? key, required this.questionList, required this.selectedOptionList})
      : super(key: key);

  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer =
      FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ResultScreenViewModel>.reactive(
      onModelReady: (model) async {
        analytics.setCurrentScreen(
            screenName: 'Result Screen',
            screenClassOverride: 'ResultScreenView');
        await model.initialise(questionList, selectedOptionList);
      },
      // onDispose: (model) => model.rewardedAd.dispose(),
      disposeViewModel: true,
      builder: (context, model, child) {
        // print('IsRewardedAdReady: ${model.isRewardedAdReady}');
        print('ListWithAdsLength: ${model.listWithAds.length}');

        return WillPopScope(
          onWillPop: () async {
            model.navigateToHomeScreen();
            return Future.value(true);
          },
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                'Timepass Trivia',
                style: Theme.of(context).appBarTheme.titleTextStyle?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios_new),
                onPressed: () {
                  model.navigateToHomeScreen();
                },
              ),
              centerTitle: true,
            ),
            body: model.isBusy
                ? Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          // height: 150,
                          child: Center(
                            child: Column(
                              children: [
                                Image.asset('assets/${model.resultText}.png'),
                                Text(
                                  'SCORE: ${model.correctAnswers} / ${model.questionList.length}',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                )
                              ],
                            ),
                          ),
                        ),
                        ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          primary: false,
                          padding: EdgeInsets.symmetric(
                              vertical: 40.0, horizontal: 8.0),
                          itemCount: model.listWithAds.length,
                          itemBuilder: (context, index) {
                            if (model.listWithAds[index] is TriviaQuestion) {
                              return Card(
                                color: Theme.of(context).primaryColor,
                                child: ListTile(
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16.0),
                                  leading: Container(
                                    // height: 40,
                                    // width: 40,
                                    child: CircleAvatar(
                                      backgroundColor: Color(0xFFA198EB),
                                      child: Text(
                                        '${questionList.indexOf(model.listWithAds[index] as TriviaQuestion) + 1}',
                                      ),
                                    ),
                                  ),
                                  title: Text(AppConstants.unescape.convert(
                                      (model.listWithAds.elementAt(index)
                                                  as TriviaQuestion)
                                              .question ??
                                          '')),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Your Answer: '),
                                          Expanded(
                                            child: Text(
                                              AppConstants.unescape.convert(
                                                  model.selectedOptionList
                                                          .elementAt(index) ??
                                                      ''),
                                              style: TextStyle(
                                                color: (model.selectedOptionList
                                                            .elementAt(index) ==
                                                        (model.listWithAds
                                                                    .elementAt(
                                                                        index)
                                                                as TriviaQuestion)
                                                            .correct_answer)
                                                    ? Colors.green
                                                    : Colors.red,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Correct Answer: '),
                                          Expanded(
                                            child: Text(AppConstants.unescape
                                                .convert((model.listWithAds
                                                                .elementAt(
                                                                    index)
                                                            as TriviaQuestion)
                                                        .correct_answer ??
                                                    '')),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              return Container(
                                // color: Colors.white,
                                height: 50.0,
                                child: AdWidget(
                                    ad: model.listWithAds[index] as BannerAd),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
          ),
        );
      },
      viewModelBuilder: () => ResultScreenViewModel(),
    );
  }
}
