import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/data/mock_video_lyrics_data.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/widgets/lyric_card.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/widgets/mock_video_player.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/widgets/app_drawer.dart';

class VideoLyricsScreen extends StatefulWidget {
  static const String routeName = '/video-lyrics';

  const VideoLyricsScreen({super.key});

  @override
  State<VideoLyricsScreen> createState() => _VideoLyricsScreenState();
}

class _VideoLyricsScreenState extends State<VideoLyricsScreen> {
  int _currentLineIndex = 0;
  bool _isPlaying = false;
  Timer? _timer;
  final ScrollController _scrollController = ScrollController();
  double _progress = 0.0;
  int _elapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    // Auto-start playing
    _startPlaying();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _startPlaying() {
    setState(() {
      _isPlaying = true;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_elapsedSeconds < 60) {
        // Update time every second
        setState(() {
          _elapsedSeconds += 1;
          _progress = _elapsedSeconds / 60.0; // 1:00 = 60 seconds
          
          // Calculate current line based on elapsed time
          _currentLineIndex = _getCurrentLineIndex();
        });
        _smoothScrollToCurrentLine();
      } else {
        // Loop back to start
        setState(() {
          _currentLineIndex = 0;
          _elapsedSeconds = 0;
          _progress = 0.0;
        });
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      }
    });
  }
  
  int _getCurrentLineIndex() {
    // Find the current line based on elapsed time
    for (int i = mockVideoSong.lyrics.length - 1; i >= 0; i--) {
      if (_elapsedSeconds >= mockVideoSong.lyrics[i].timestamp) {
        return i;
      }
    }
    return 0;
  }

  void _pausePlaying() {
    setState(() {
      _isPlaying = false;
    });
    _timer?.cancel();
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _pausePlaying();
    } else {
      _startPlaying();
    }
  }

  void _onSeek(double value) {
    // Pause playback during seeking
    _pausePlaying();
    
    // Update time based on slider value
    setState(() {
      _progress = value;
      _elapsedSeconds = (value * 60).toInt(); // 1:00 = 60 seconds
      _currentLineIndex = _getCurrentLineIndex();
    });
    
    // Scroll to the new position
    _smoothScrollToCurrentLine();
  }

  void _smoothScrollToCurrentLine() {
    if (_scrollController.hasClients) {
      final double itemHeight = 140.0; // Updated for Spotify-style larger cards
      final double screenHeight = MediaQuery.of(context).size.height;
      final double videoHeight = screenHeight * 0.35;
      final double lyricsAreaHeight = screenHeight - videoHeight - kToolbarHeight - MediaQuery.of(context).padding.top;
      
      // Calculate offset to center the current card
      final double centerOffset = (lyricsAreaHeight / 2) - (itemHeight / 2);
      final double targetOffset = (_currentLineIndex * itemHeight) - centerOffset;
      
      // Smooth, gradual scrolling every second
      _scrollController.animateTo(
        targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
        duration: Duration(milliseconds: 800),
        curve: Curves.easeOut,
      );
    }
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(1, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final videoHeight = screenHeight * 0.35;

    return Scaffold(
      appBar: AppBar(
        title: Text("Learn with Music"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: AppDrawer(),
      body: Column(
        children: [
          // Video Player Area
          SizedBox(
            height: videoHeight,
            child: MockVideoPlayer(
              isPlaying: _isPlaying,
              onPlayPause: _togglePlayPause,
              progress: _progress,
              currentTime: _formatTime(_elapsedSeconds),
              totalTime: mockVideoSong.duration,
              onSeek: _onSeek,
            ),
          ),

          // Lyrics Area
          Expanded(
            child: Container(
              color: Colors.white,
              child: ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(vertical: 16),
                itemCount: mockVideoSong.lyrics.length,
                itemBuilder: (context, index) {
                  final lyric = mockVideoSong.lyrics[index];
                  return LyricCard(
                    spanish: lyric.spanish,
                    english: lyric.english,
                    isHighlighted: index == _currentLineIndex,
                    onTap: () {
                      // Optional: Allow manual selection
                      _pausePlaying();
                      setState(() {
                        _currentLineIndex = index;
                        // Set elapsed time to the timestamp of the selected line
                        _elapsedSeconds = mockVideoSong.lyrics[index].timestamp.toInt();
                        _progress = _elapsedSeconds / 60.0;
                      });
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

