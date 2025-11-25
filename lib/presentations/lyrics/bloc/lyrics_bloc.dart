import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mini_canary_lyrics/config/di/locator.dart';
import 'package:mini_canary_lyrics/presentations/lyrics/data/models/lyric_model.dart';
import 'package:mini_canary_lyrics/presentations/lyrics/data/services/lyrics_provider.dart';

part 'lyrics_event.dart';

part 'lyrics_state.dart';

class LyricsBloc extends Bloc<LyricsEvent, LyricsState> {
  final LyricsProvider _lyricsProvider = locator.get<LyricsProvider>();

  LyricsBloc() : super(LyricsState()) {
    on<LoadLyrics>(_loadLyrics);

    on<SelectLineEvent>((event, emit) {
      emit(state.copyWith(currentLine: event.lineIndex));
    });
  }

  FutureOr<void> _loadLyrics(event, Emitter<LyricsState> emit) async {
    final lyrics = await _lyricsProvider.fetchLyrics();
    emit(state.copyWith(lyrics: lyrics));
  }
}
