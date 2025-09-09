class Song {
  final String title;
  final String artist;
  final String filePath;
  final Duration duration;

  Song({
    required this.title,
    required this.artist,
    required this.filePath,
    this.duration = Duration.zero,
  });
}
