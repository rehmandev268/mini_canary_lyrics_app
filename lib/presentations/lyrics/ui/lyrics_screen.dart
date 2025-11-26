import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_canary_lyrics/presentations/lyrics/bloc/lyrics_bloc.dart';
import 'package:mini_canary_lyrics/presentations/quiz/bloc/quiz_bloc.dart';
import 'package:mini_canary_lyrics/presentations/quiz/ui/quiz_screen.dart';

class LyricsScreen extends StatelessWidget {
  static const String routeName = '/lyrics';
  
  const LyricsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lyrics")),
      body: BlocBuilder<LyricsBloc, LyricsState>(
        builder: (context, state) {
          return Column(
            children: [
              const SizedBox(height: 12),
              const Text(
                "Parole Parole",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Artist: Dalida",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 12),

              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemCount: state.lyrics.length,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final line = state.lyrics[index];
                    final isCurrent = state.currentLine == index;

                    return Card(
                      color: isCurrent ? Color(0xFFF3EFFF) : null,
                      child: ListTile(
                        title: Text(
                          line.foreign,
                          style: TextStyle(
                            fontWeight: isCurrent
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        subtitle: Text(
                          line.english,
                          style: TextStyle(
                            color: isCurrent ? Color(0xFF6B46C1) : Colors.grey[700],
                          ),
                        ),
                        onTap: () => context.read<LyricsBloc>().add(
                          SelectLineEvent(index),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 35.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    child: const Text(
                      "Take Quiz",
                      style: TextStyle(fontSize: 20),
                    ),
                    onPressed: () {
                      context.read<QuizBloc>().add(LoadQuiz());
                      Navigator.pushNamed(context, QuizScreen.routeName);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
