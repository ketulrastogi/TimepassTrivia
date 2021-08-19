import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:stacked/stacked.dart';
import 'package:timepasstrivia/constants/const.dart';
import 'package:timepasstrivia/ui/screens/quiz/quiz_viewmodel.dart';

class QuizScreenView extends StatelessWidget {
  final String? category;
  final String? difficulty;
  const QuizScreenView({Key? key, this.category, this.difficulty})
      : super(key: key);

  static FirebaseAnalytics analytics = FirebaseAnalytics();
  static FirebaseAnalyticsObserver observer =
      FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width - 32;
    return ViewModelBuilder<QuizScreenViewModel>.reactive(
      onModelReady: (model) async {
        analytics.setCurrentScreen(
            screenName: 'Result Screen',
            screenClassOverride: 'ResultScreenView');
        analytics.logSelectContent(
            contentType: '$difficulty!', itemId: '$category!}');
        return await model.initialise(category!, width, difficulty!);
      },
      onDispose: (model) => model.bannerAd.dispose(),
      disposeViewModel: true,
      builder: (context, model, child) {
        double width = MediaQuery.of(context).size.width;
        double height = MediaQuery.of(context).size.height;
        return WillPopScope(
          onWillPop: () async {
            return await Future.value(false);
          },
          child: Scaffold(
            body: Stack(
              children: [
                model.isBusy
                    ? Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                              Theme.of(context).accentColor),
                        ),
                      )
                    : (model.currentQuestion == null)
                        ? SizedBox()
                        : SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(top: 24.0),
                                          height: height * 0.05,
                                          child: Stack(
                                            children: [
                                              Container(
                                                width: ((model
                                                                .timer?.tick ??
                                                            0) <
                                                        3)
                                                    ? model.timerWidgetWidthByTen *
                                                        2
                                                    : model.timerWidgetWidth,
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      Colors.purpleAccent,
                                                      Colors.pinkAccent,
                                                    ],
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          ((model.timer?.tick ??
                                                                      0) <
                                                                  3)
                                                              ? 128
                                                              : 128.0),
                                                ),
                                              ),
                                              Positioned(
                                                right: 8,
                                                child: SizedBox(
                                                  height: 32.0,
                                                  child: Center(
                                                    child: Icon(
                                                      Icons.timer,
                                                      size: 18.0,
                                                      color: Color(0xFFA198EB),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Color(0xFFA198EB),
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          24.0),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 16.0),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              'Question ${model.currentIndex + 1}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline4
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                            Text(
                                              ' / ${model.questionList.length}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .subtitle1
                                                  ?.copyWith(
                                                    fontSize: 24.0,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        Divider(),
                                        Container(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height /
                                              4,
                                          child: Text(
                                            AppConstants.unescape.convert(
                                                '${model.questionList.elementAt(model.currentIndex).question}'),
                                            style: Theme.of(context)
                                                .textTheme
                                                .headline5
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        ...model.options
                                            .map(
                                              (String? option) => Padding(
                                                padding: EdgeInsets.only(
                                                    bottom:
                                                        model.options.last ==
                                                                option
                                                            ? 0.0
                                                            : 8.0),
                                                child: MaterialButton(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 4.0,
                                                      horizontal: 8.0),
                                                  color: Theme.of(context)
                                                      .primaryColor,
                                                  onPressed: () {
                                                    model.setSelectedOption(
                                                        option!);
                                                  },
                                                  shape: RoundedRectangleBorder(
                                                    side: BorderSide(
                                                      color: option ==
                                                              model
                                                                  .selectedOption
                                                          ? Colors.orangeAccent
                                                          : Color(0xFFA198EB),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                  ),
                                                  child: ListTile(
                                                    title: Text(
                                                      AppConstants.unescape
                                                          .convert('$option'),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .headline6,
                                                    ),
                                                    trailing: option ==
                                                            model.selectedOption
                                                        ? Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    4.0),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Colors
                                                                  .orangeAccent,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          32.0),
                                                            ),
                                                            child: Icon(
                                                              Icons.done,
                                                              color: Theme.of(
                                                                      context)
                                                                  .primaryColor,
                                                            ),
                                                          )
                                                        : SizedBox.shrink(),
                                                    // trailing: ,
                                                    dense: true,
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList()
                                      ],
                                    ),
                                    SizedBox(
                                      height: 16,
                                    ),
                                    Center(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          primary: Colors.pinkAccent,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 32.0, vertical: 12.0),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(32.0),
                                          ),
                                        ),
                                        onPressed: model.selectedOption != null
                                            ? () {
                                                if (model.currentIndex <
                                                    model.noOfQuestions!) {
                                                  model.nextQuestion();
                                                } else {
                                                  print(
                                                      'CurrentIndex: ${model.currentIndex}');
                                                  print(
                                                      'SelectedOptionsLength: ${model.selectedOptionList.length}');
                                                  model.calculateResult();
                                                  // Navigator.of(context).pushAndRemoveUntil(
                                                  //     MaterialPageRoute(builder: (context) => ResultScreen()),
                                                  //     (route) => false);
                                                }
                                              }
                                            : null,
                                        child: Text(
                                          model.currentIndex ==
                                                  model.noOfQuestions! - 1
                                              ? 'SUBMIT'
                                              : 'NEXT',
                                          style: Theme.of(context)
                                              .textTheme
                                              .headline6
                                              ?.copyWith(),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 56,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                if (model.isBannerAdReady)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        // color: Colors.white,
                        width: model.bannerAd.size.width.toDouble(),
                        height: model.bannerAd.size.height.toDouble(),
                        child: AdWidget(ad: model.bannerAd),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
      viewModelBuilder: () => QuizScreenViewModel(),
    );
  }
}
