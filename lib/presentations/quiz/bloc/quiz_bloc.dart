import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_canary_lyrics/config/di/locator.dart';
import 'package:mini_canary_lyrics/presentations/quiz/data/model/quiz_model.dart';
import 'package:mini_canary_lyrics/presentations/quiz/data/quiz_provider.dart';

part 'quiz_event.dart';

part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizProvider _provider = locator.get<QuizProvider>();

  QuizBloc() : super(QuizState()) {
    on<LoadQuiz>(_loadQuiz);
    on<SelectAnswer>(_selectAnswer);
    on<SubmitQuiz>(_submitQuiz);
  }

  FutureOr<void> _loadQuiz(LoadQuiz event, Emitter<QuizState> emit) async {
    try {
      emit(state.copyWith(status: QuizStatus.loading));
      final quizQuestions = await _provider.fetchQuizQuestions();
      final selectedAnswers = List<int?>.filled(quizQuestions.length, null);
      emit(
        state.copyWith(
          status: QuizStatus.loaded,
          questions: quizQuestions,
          selectedAnswers: selectedAnswers,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: QuizStatus.error));
    }
  }

  FutureOr<void> _selectAnswer(SelectAnswer event, Emitter<QuizState> emit) {
    final updated = List<int?>.from(state.selectedAnswers);
    updated[event.questionIndex] = event.optionIndex;

    emit(state.copyWith(selectedAnswers: updated));
  }

  FutureOr<void> _submitQuiz(SubmitQuiz event, Emitter<QuizState> emit) {
    int score = 0;
    for (int i = 0; i < state.questions.length; i++) {
      if (state.selectedAnswers[i] == state.questions[i].answerIndex) {
        score++;
      }
    }
    emit(state.copyWith(status: QuizStatus.submitted, score: score));
  }
}
