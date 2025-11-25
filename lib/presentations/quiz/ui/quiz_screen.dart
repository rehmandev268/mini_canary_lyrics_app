import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_canary_lyrics/presentations/quiz/bloc/quiz_bloc.dart';

class QuizScreen extends StatelessWidget {
  static const String routeName = '/quiz';

  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quiz")),
      body: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: state.questions.length,
                    itemBuilder: (context, index) {
                      final q = state.questions[index];

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                q.question,
                                style: const TextStyle(fontSize: 18),
                              ),
                              const SizedBox(height: 10),
                              for (int i = 0; i < q.options.length; i++)
                                RadioGroup<int>(
                                  groupValue: state.selectedAnswers[index],
                                  onChanged: (value) {
                                    context.read<QuizBloc>().add(
                                      SelectAnswer(index, value!),
                                    );
                                  },
                                  child: RadioListTile<int>(
                                    title: Text(q.options[i]),
                                    value: i,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: BlocListener<QuizBloc, QuizState>(
                    listener: (context, state) {
                      if (state.status == QuizStatus.submitted) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            title: const Text(
                              "🎉 Quiz Submitted!",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            content: Text(
                              "You got ${state.score}/3 correct",
                              style: const TextStyle(fontSize: 18),
                            ),
                            actions: [
                              TextButton(
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.blue,
                                ),
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text("OK"),
                              ),
                            ],
                          ),
                        );

                      }
                    },
                    child: ElevatedButton(
                      onPressed: () {
                        if (state.status == QuizStatus.submitted) {
                          return;
                        }
                        if (state.selectedAnswers.contains(null)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please answer all questions"),
                            ),
                          );
                          return;
                        }
                        context.read<QuizBloc>().add(SubmitQuiz());
                      },
                      child: const Text(
                        "Submit",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
