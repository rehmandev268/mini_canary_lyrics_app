part of 'quiz_bloc.dart';

enum QuizStatus { initial, loading, loaded, error, submitted }

class QuizState extends Equatable {
  final List<QuizQuestion> questions;
  final List<int?> selectedAnswers;
  final int? score;
  final QuizStatus status;

  const QuizState({
    this.questions = const [],
    this.selectedAnswers = const [],
    this.score,
    this.status = QuizStatus.initial,
  });

  QuizState copyWith({
    List<QuizQuestion>? questions,
    List<int?>? selectedAnswers,
    int? score,
    QuizStatus? status,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      score: score ?? this.score,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [questions, selectedAnswers, score, status];
}
