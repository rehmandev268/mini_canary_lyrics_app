import 'package:flutter/material.dart';
import 'package:mini_canary_lyrics/presentations/lyrics/ui/lyrics_screen.dart';
import 'package:mini_canary_lyrics/presentations/quiz/ui/quiz_screen.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/ui/caption_lyrics_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF6B46C1),
                    Color(0xFF8B5FE8),
                  ],
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.music_note_rounded,
                    size: 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Mini Canary",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Learn Languages with Music",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Video Lyrics (Current)
            ListTile(
              leading: Icon(
                Icons.play_circle_filled,
                color: Color(0xFF6B46C1),
              ),
              title: Text(
                'Video Lyrics',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Learn with music videos'),
              selected: true,
              selectedTileColor: Color(0xFF6B46C1).withValues(alpha: 0.1),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            Divider(height: 1),

            // YouTube-Style Caption Lyrics
            ListTile(
              leading: Icon(
                Icons.closed_caption,
                color: Colors.grey[700],
              ),
              title: Text('YouTube-Style Captions'),
              subtitle: Text('Lyrics as video captions'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, CaptionLyricsScreen.routeName);
              },
            ),

            // Original Lyrics
            ListTile(
              leading: Icon(
                Icons.library_music,
                color: Colors.grey[700],
              ),
              title: Text('Lyrics Library'),
              subtitle: Text('Browse song lyrics'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, LyricsScreen.routeName);
              },
            ),

            // Quiz
            ListTile(
              leading: Icon(
                Icons.quiz,
                color: Colors.grey[700],
              ),
              title: Text('Practice Quiz'),
              subtitle: Text('Test your knowledge'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, QuizScreen.routeName);
              },
            ),

            Divider(height: 1),

            // Settings (Optional placeholder)
            ListTile(
              leading: Icon(
                Icons.settings,
                color: Colors.grey[700],
              ),
              title: Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Settings coming soon!')),
                );
              },
            ),

            // About (Optional placeholder)
            ListTile(
              leading: Icon(
                Icons.info_outline,
                color: Colors.grey[700],
              ),
              title: Text('About'),
              onTap: () {
                Navigator.pop(context);
                showAboutDialog(
                  context: context,
                  applicationName: 'Mini Canary',
                  applicationVersion: '1.0.0',
                  applicationIcon: Icon(
                    Icons.music_note_rounded,
                    size: 40,
                    color: Color(0xFF6B46C1),
                  ),
                  children: [
                    Text('Learn languages through music and lyrics!'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

