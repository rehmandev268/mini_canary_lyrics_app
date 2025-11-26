class VideoLyricLine {
  final String spanish;
  final String english;
  final double timestamp; // in seconds

  const VideoLyricLine({
    required this.spanish,
    required this.english,
    required this.timestamp,
  });
}

class VideoSongData {
  final String title;
  final String artist;
  final String duration;
  final List<VideoLyricLine> lyrics;

  const VideoSongData({
    required this.title,
    required this.artist,
    required this.duration,
    required this.lyrics,
  });
}

const mockVideoSong = VideoSongData(
  title: "Mi Corazón Canta",
  artist: "Luna y Sol",
  duration: "1:00",
  lyrics: [
    VideoLyricLine(
      spanish: "Cuando el sol despierta",
      english: "When the sun awakens",
      timestamp: 0.0,
    ),
    VideoLyricLine(
      spanish: "Mi corazón canta por ti",
      english: "My heart sings for you",
      timestamp: 5.0,
    ),
    VideoLyricLine(
      spanish: "En cada amanecer",
      english: "In every sunrise",
      timestamp: 10.0,
    ),
    VideoLyricLine(
      spanish: "Sueño con verte otra vez",
      english: "I dream of seeing you again",
      timestamp: 15.0,
    ),
    VideoLyricLine(
      spanish: "Las estrellas brillan",
      english: "The stars shine",
      timestamp: 20.0,
    ),
    VideoLyricLine(
      spanish: "Como tus ojos al reír",
      english: "Like your eyes when you laugh",
      timestamp: 25.0,
    ),
    VideoLyricLine(
      spanish: "Y la luna me habla",
      english: "And the moon speaks to me",
      timestamp: 30.0,
    ),
    VideoLyricLine(
      spanish: "De tu amor sin fin",
      english: "Of your endless love",
      timestamp: 35.0,
    ),
    VideoLyricLine(
      spanish: "Bailamos bajo el cielo",
      english: "We dance under the sky",
      timestamp: 40.0,
    ),
    VideoLyricLine(
      spanish: "Perdidos en la noche",
      english: "Lost in the night",
      timestamp: 45.0,
    ),
    VideoLyricLine(
      spanish: "Tu voz es mi melodía",
      english: "Your voice is my melody",
      timestamp: 50.0,
    ),
    VideoLyricLine(
      spanish: "Mi razón de vivir",
      english: "My reason to live",
      timestamp: 55.0,
    ),
  ],
);

