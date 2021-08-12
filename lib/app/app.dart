import 'package:timepasstrivia/constants/ad_helper.dart';
import 'package:timepasstrivia/services/trivia_service.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:timepasstrivia/ui/screens/home/home_view.dart';
import 'package:timepasstrivia/ui/screens/quiz/quiz_view.dart';
import 'package:timepasstrivia/ui/screens/result/result_view.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: HomeScreenView, initial: true),
    MaterialRoute(page: QuizScreenView),
    MaterialRoute(page: ResultScreenView),
  ],
  dependencies: [
    // Lazy singletons
    LazySingleton(classType: DialogService),
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: TriviaService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: SnackbarService),
    LazySingleton(classType: AdHelper),

    // singletons
  ],
)
class App {
  /** This class has no puporse besides housing the annotation that generates the required functionality **/
}
