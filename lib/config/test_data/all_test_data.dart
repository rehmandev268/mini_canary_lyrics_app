import 'package:mini_canary_lyrics/presentations/lyrics/data/models/lyric_model.dart';
import 'package:mini_canary_lyrics/presentations/quiz/data/model/quiz_model.dart';

List<LyricLine> testLyrics = [
  LyricLine(foreign: "La la la…", english: "La la la…"),
  LyricLine(foreign: "Bonjour mon ami", english: "Hello my friend"),
  LyricLine(foreign: "Je t’aime", english: "I love you"),
  LyricLine(foreign: "Parole parole…", english: "Words, words…"),
  LyricLine(foreign: "C’est la vie", english: "That's life"),
  LyricLine(foreign: "Un deux trois", english: "One two three"),
];

List<QuizQuestion> testQuizQuestions = [
  QuizQuestion(
    question: "What is the English translation of 'Bonjour mon ami'?",
    options: ["Goodbye my friend", "Hello my friend", "See you later"],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: "What does 'Je t’aime' mean in English?",
    options: ["I hate you", "I love you", "I miss you"],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: "Translate 'C’est la vie' to English.",
    options: ["That's life", "That's love", "That's fun"],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: "What is 'Un deux trois' in English?",
    options: ["One two three", "Four five six", "Seven eight nine"],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: "What does 'Parole parole' translate to?",
    options: ["Words, words", "Silence, silence", "Music, music"],
    answerIndex: 0,
  ),
];
