import 'package:equatable/equatable.dart';

class LyricLine extends Equatable {
  final String foreign;
  final String english;

  const LyricLine({required this.foreign, required this.english});

  LyricLine copyWith({String? foreign, String? english}) {
    return LyricLine(
      foreign: foreign ?? this.foreign,
      english: english ?? this.english,
    );
  }

  @override
  List<Object> get props => [foreign, english];
}
