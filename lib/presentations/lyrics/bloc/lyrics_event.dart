part of 'lyrics_bloc.dart';

sealed class LyricsEvent extends Equatable {
  const LyricsEvent();

  @override
  List<Object> get props => [];
}

class LoadLyrics extends LyricsEvent {
  const LoadLyrics();
}

class SelectLineEvent extends LyricsEvent {
  final int lineIndex;

  const SelectLineEvent(this.lineIndex);

  @override
  List<Object> get props => [lineIndex];
}
