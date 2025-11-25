part of 'quiz_bloc.dart';

sealed class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object> get props => [];
}

final class LoadQuiz extends QuizEvent {
  const LoadQuiz();
}

class SelectAnswer extends QuizEvent {
  final int questionIndex;
  final int optionIndex;

  const SelectAnswer(this.questionIndex, this.optionIndex);

  @override
  List<Object> get props => [questionIndex, optionIndex];
}

final class SubmitQuiz extends QuizEvent {
  const SubmitQuiz();
}

