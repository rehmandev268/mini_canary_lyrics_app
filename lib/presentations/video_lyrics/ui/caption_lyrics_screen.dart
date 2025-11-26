import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/data/mock_video_lyrics_data.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/widgets/caption_overlay.dart';
import 'package:mini_canary_lyrics/presentations/video_lyrics/widgets/app_drawer.dart';

class CaptionLyricsScreen extends StatefulWidget {
  static const String routeName = '/caption-lyrics';

  const CaptionLyricsScreen({super.key});

  @override
  State<CaptionLyricsScreen> createState() => _CaptionLyricsScreenState();
}

class _CaptionLyricsScreenState extends State<CaptionLyricsScreen> {
  int _currentLineIndex = 0;
  bool _isPlaying = false;
  Timer? _timer;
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
    super.dispose();
  }

  void _startPlaying() {
    setState(() {
      _isPlaying = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_elapsedSeconds < 60) {
        // Update time every second
        setState(() {
          _elapsedSeconds += 1;
          _progress = _elapsedSeconds / 60.0; // 1:00 = 60 seconds
          
          // Calculate current line based on elapsed time
          _currentLineIndex = _getCurrentLineIndex();
        });
      } else {
        // Loop back to start
        setState(() {
          _currentLineIndex = 0;
          _elapsedSeconds = 0;
          _progress = 0.0;
        });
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
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(1, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final currentLyric = mockVideoSong.lyrics[_currentLineIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("YouTube-Style Captions"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: const AppDrawer(),
      body: Stack(
        children: [
          // Full-screen video player background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1a1a2e),
                  Color(0xFF16213e),
                ],
              ),
            ),
            child: Column(
              children: [
                const Spacer(),
                // Center music icon
                Icon(
                  Icons.music_note,
                  size: 100,
                  color: Colors.white.withOpacity(0.2),
                ),
                const SizedBox(height: 24),
                // Song info
                Text(
                  mockVideoSong.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  mockVideoSong.artist,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),

          // Caption overlay
          CaptionOverlay(
            spanish: currentLyric.spanish,
            english: currentLyric.english,
            show: true,
          ),

          // Play/Pause button in center
          Center(
            child: GestureDetector(
              onTap: _togglePlayPause,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF6B46C1).withOpacity(0.9),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6B46C1).withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
          ),

          // Progress bar and controls at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    // Interactive progress slider
                    SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 4,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                        activeTrackColor: const Color(0xFF6B46C1),
                        inactiveTrackColor: Colors.white.withOpacity(0.3),
                        thumbColor: const Color(0xFF6B46C1),
                        overlayColor: const Color(0xFF6B46C1).withOpacity(0.3),
                      ),
                      child: Slider(
                        value: _progress.clamp(0.0, 1.0),
                        onChanged: _onSeek,
                        min: 0.0,
                        max: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Time indicators
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatTime(_elapsedSeconds),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            mockVideoSong.duration,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

