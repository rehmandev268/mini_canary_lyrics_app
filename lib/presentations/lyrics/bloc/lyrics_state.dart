part of 'lyrics_bloc.dart';

class LyricsState extends Equatable {
  final List<LyricLine> lyrics;

  final int currentLine;

  const LyricsState({this.lyrics = const [], this.currentLine = 0});

  @override
  List<Object> get props => [lyrics, currentLine];

  LyricsState copyWith({List<LyricLine>? lyrics, int? currentLine}) {
    return LyricsState(
      lyrics: lyrics ?? this.lyrics,
      currentLine: currentLine ?? this.currentLine,
    );
  }
}
