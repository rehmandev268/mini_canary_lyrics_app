import 'package:get_it/get_it.dart';
import 'package:mini_canary_lyrics/presentations/authentication/data/auth_provider.dart';
import 'package:mini_canary_lyrics/presentations/lyrics/data/services/lyrics_provider.dart'
    show LyricsProvider;
import 'package:mini_canary_lyrics/presentations/quiz/data/quiz_provider.dart';

final GetIt locator = GetIt.instance;

void initServices() {
  /// locator.registerSingleton<AuthenticationProvider>(AuthenticationProvider());
  locator.registerSingleton<AuthenticationProvider>(AuthenticationProvider());
  locator.registerSingleton<LyricsProvider>(LyricsProvider());
  locator.registerSingleton<QuizProvider>(QuizProvider());
}
