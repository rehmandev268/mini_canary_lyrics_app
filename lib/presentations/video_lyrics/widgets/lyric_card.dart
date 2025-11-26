import 'package:flutter/material.dart';

class LyricCard extends StatelessWidget {
  final String spanish;
  final String english;
  final bool isHighlighted;
  final VoidCallback? onTap;

  const LyricCard({
    super.key,
    required this.spanish,
    required this.english,
    required this.isHighlighted,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isHighlighted ? 1.0 : 0.4,
      duration: Duration(milliseconds: 300),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Spanish lyrics (center-aligned, Spotify style)
              AnimatedDefaultTextStyle(
                duration: Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: isHighlighted ? 28 : 24,
                  fontWeight: FontWeight.bold,
                  color: isHighlighted ? Color(0xFF6B46C1) : Colors.black87,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
                child: Text(
                  spanish,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 12),
              // English translation (center-aligned, Spotify style)
              AnimatedDefaultTextStyle(
                duration: Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: isHighlighted ? 18 : 16,
                  fontWeight: FontWeight.w500,
                  color: isHighlighted ? Color(0xFF8B5FE8) : Colors.grey[600]!,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
                child: Text(
                  english,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

