import 'package:mini_canary_lyrics/config/test_data/all_test_data.dart';
import 'package:mini_canary_lyrics/presentations/lyrics/data/models/lyric_model.dart';

class LyricsProvider {
  Future<List<LyricLine>> fetchLyrics()async {
    await Future.delayed(const Duration(seconds: 1));
    return testLyrics;

  }
}