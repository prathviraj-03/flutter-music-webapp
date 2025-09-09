import 'package:flutter/material.dart';
import '../../models/song_model.dart';

class SongTile extends StatelessWidget {
  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;
  final int trackNumber;

  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
    required this.trackNumber,
  });

  String _formatDuration(Duration duration) {
    if (duration == Duration.zero) return '--:--';
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: SizedBox(
        width: 40,
        child: Center(
          child: Text(
            trackNumber.toString(),
            style: TextStyle(color: Colors.grey[400], fontSize: 16),
          ),
        ),
      ),
      title: Text(
        song.title,
        style: TextStyle(
          color: isPlaying ? accent : Colors.white,
          fontWeight: isPlaying ? FontWeight.bold : FontWeight.normal,
        ),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: song.artist.isEmpty ? null : Text(song.artist, style: TextStyle(color: Colors.grey[400])),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _formatDuration(song.duration),
            style: TextStyle(color: Colors.grey[400]),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: Icon(
              isPlaying ? Icons.pause : Icons.play_arrow,
              color: isPlaying ? accent : Colors.grey[400],
            ),
            onPressed: onTap,
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
