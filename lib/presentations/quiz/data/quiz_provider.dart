import 'package:mini_canary_lyrics/config/test_data/all_test_data.dart';
import 'package:mini_canary_lyrics/presentations/quiz/data/model/quiz_model.dart';

class QuizProvider {
  Future<List<QuizQuestion>> fetchQuizQuestions() async {
    await Future.delayed(const Duration(seconds: 1));
    return testQuizQuestions;
  }
}
