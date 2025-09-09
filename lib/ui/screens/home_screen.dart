import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../../models/song_model.dart';
import '../widgets/song_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AudioPlayer _player = AudioPlayer();
  Song? _currentSong;
  bool _isPlaying = false;
  String _search = "";

  // List of all songs in assets/Top50hindi
  final List<Song> _allSongs = [
      Song(title: "Aap Jaise Koi (1998 MiB Mix)", artist: "", filePath: "assets/Top50hindi/Aap Jaise Koi (1998 MiB Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Aashiqui Mein Had Se", artist: "", filePath: "assets/Top50hindi/Aashiqui Mein Had Se (DJJOhAL.Com).mp3"),
      Song(title: "Aate Jate Jo Milta Hai", artist: "", filePath: "assets/Top50hindi/Aate Jate Jo Milta Hai (DJJOhAL.Com).mp3"),
      Song(title: "Bed", artist: "", filePath: "assets/Top50hindi/Bed (DJJOhAL.Com).mp3"),
      Song(title: "Bheegi Bheegi Raaton Mein", artist: "", filePath: "assets/Top50hindi/Bheegi Bheegi Raaton Mein (DJJOhAL.Com).mp3"),
      Song(title: "Boom Boom Pow", artist: "", filePath: "assets/Top50hindi/Boom Boom Pow (DJJOhAL.Com).mp3"),
      Song(title: "Boondon Se Baatein", artist: "", filePath: "assets/Top50hindi/Boondon Se Baatein (DJJOhAL.Com).mp3"),
      Song(title: "Calle Ocho", artist: "", filePath: "assets/Top50hindi/Calle Ocho (DJJOhAL.Com).mp3"),
      Song(title: "Chanda Re", artist: "", filePath: "assets/Top50hindi/Chanda Re (DJJOhAL.Com).mp3"),
      Song(title: "Dekhta Hai Tu Kya", artist: "", filePath: "assets/Top50hindi/Dekhta Hai Tu Kya (DJJOhAL.Com).mp3"),
      Song(title: "Dhoondte", artist: "", filePath: "assets/Top50hindi/Dhoondte (DJJOhAL.Com).mp3"),
      Song(title: "Dil Kya Kare", artist: "", filePath: "assets/Top50hindi/Dil Kya Kare (DJJOhAL.Com).mp3"),
      Song(title: "Dooriyan (Passion Mix)", artist: "", filePath: "assets/Top50hindi/Dooriyan (Passion Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Drunken Birthday Sex", artist: "", filePath: "assets/Top50hindi/Drunken Birthday Sex (DJJOhAL.Com).mp3"),
      Song(title: "Ghajab", artist: "", filePath: "assets/Top50hindi/Ghajab (DJJOhAL.Com).mp3"),
      Song(title: "Hai Junoon (Velvet Mix)", artist: "", filePath: "assets/Top50hindi/Hai Junoon (Velvet Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Haule Haule (Heartless Mix)", artist: "", filePath: "assets/Top50hindi/Haule Haule (Heartless Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Hit The Floor (The Power Rmx)", artist: "", filePath: "assets/Top50hindi/Hit The Floor (The Power Rmx) (DJJOhAL.Com).mp3"),
      Song(title: "Hum Bhi Samajh", artist: "", filePath: "assets/Top50hindi/Hum Bhi Samajh (DJJOhAL.Com).mp3"),
      Song(title: "Hum Tumhen Chahte Hain Aise", artist: "", filePath: "assets/Top50hindi/Hum Tumhen Chahte Hain Aise (DJJOhAL.Com).mp3"),
      Song(title: "Ik Rupiya", artist: "", filePath: "assets/Top50hindi/Ik Rupiya (DJJOhAL.Com).mp3"),
      Song(title: "Kaate Nahin Kate", artist: "", filePath: "assets/Top50hindi/Kaate Nahin Kate (DJJOhAL.Com).mp3"),
      Song(title: "Kaise Bani (Latin House Refix)", artist: "", filePath: "assets/Top50hindi/Kaise Bani (Latin House Refix) (DJJOhAL.Com).mp3"),
      Song(title: "Lathhe Di Chadar", artist: "", filePath: "assets/Top50hindi/Lathhe Di Chadar (DJJOhAL.Com).mp3"),
      Song(title: "Ma Da Ladla (Gaga Mix)", artist: "", filePath: "assets/Top50hindi/Ma Da Ladla (Gaga Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Mar Javan (U Can Do It Mix)", artist: "", filePath: "assets/Top50hindi/Mar Javan (U Can Do It Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Marjaani  (Way I R Mix)", artist: "", filePath: "assets/Top50hindi/Marjaani  (Way I R Mix) (DJJOhAL.Com).mp3"),
      Song(title: "Marjaani", artist: "", filePath: "assets/Top50hindi/Marjaani (DJJOhAL.Com).mp3"),
      Song(title: "Mera Dil Leke Dekho", artist: "", filePath: "assets/Top50hindi/Mera Dil Leke Dekho (DJJOhAL.Com).mp3"),
      Song(title: "Na Kajre Ki Dhaar", artist: "", filePath: "assets/Top50hindi/Na Kajre Ki Dhaar (DJJOhAL.Com).mp3"),
      Song(title: "Nasha Nashila (Ft Kevin Little Rmx)", artist: "", filePath: "assets/Top50hindi/Nasha Nashila (Ft Kevin Little Rmx) (DJJOhAL.Com).mp3"),
      Song(title: "Nikki Nikki", artist: "", filePath: "assets/Top50hindi/Nikki Nikki (DJJOhAL.Com).mp3"),
      Song(title: "Nisha", artist: "", filePath: "assets/Top50hindi/Nisha (DJJOhAL.Com).mp3"),
      Song(title: "O Re Lakad", artist: "", filePath: "assets/Top50hindi/O Re Lakad (DJJOhAL.Com).mp3"),
      Song(title: "Pal Pal", artist: "", filePath: "assets/Top50hindi/Pal Pal (DJJOhAL.Com).mp3"),
      Song(title: "Phir Milenge", artist: "", filePath: "assets/Top50hindi/Phir Milenge (DJJOhAL.Com).mp3"),
      Song(title: "Piya Bavari", artist: "", filePath: "assets/Top50hindi/Piya Bavari (DJJOhAL.Com).mp3"),
      Song(title: "Punjaban Soni Lagdi", artist: "", filePath: "assets/Top50hindi/Punjaban Soni Lagdi (DJJOhAL.Com).mp3"),
      Song(title: "Rang De Basanti", artist: "", filePath: "assets/Top50hindi/Rang De Basanti (DJJOhAL.Com).mp3"),
      Song(title: "Rangeela Rangeela", artist: "", filePath: "assets/Top50hindi/Rangeela Rangeela (DJJOhAL.Com).mp3"),
      Song(title: "Shaam Mastani", artist: "", filePath: "assets/Top50hindi/Shaam Mastani (DJJOhAL.Com).mp3"),
      Song(title: "Sound Of Tha Police (Partybreak 2009)", artist: "", filePath: "assets/Top50hindi/Sound Of Tha Police (Partybreak 2009) (DJJOhAL.Com).mp3"),
      Song(title: "Subah Hogi", artist: "", filePath: "assets/Top50hindi/Subah Hogi (DJJOhAL.Com).mp3"),
      Song(title: "Tennu Le Ft Aynell (Colle Rmx)", artist: "", filePath: "assets/Top50hindi/Tennu Le Ft Aynell (Colle Rmx) (DJJOhAL.Com).mp3"),
      Song(title: "Tenu Le Ke", artist: "", filePath: "assets/Top50hindi/Tenu Le Ke (DJJOhAL.Com).mp3"),
      Song(title: "Tera Saath Hai Kitna Pyara", artist: "", filePath: "assets/Top50hindi/Tera Saath Hai Kitna Pyara (DJJOhAL.Com).mp3"),
      Song(title: "Teri Meri", artist: "", filePath: "assets/Top50hindi/Teri Meri (DJJOhAL.Com).mp3"),
      Song(title: "Teri Meri Ek Jind", artist: "", filePath: "assets/Top50hindi/Teri Meri Ek Jind (DJJOhAL.Com).mp3"),
      Song(title: "Tujhe Yaad Na Meri Ayee 2", artist: "", filePath: "assets/Top50hindi/Tujhe Yaad Na Meri Ayee 2 (DJJOhAL.Com).mp3"),
      Song(title: "Woh Jo Kahan Tha", artist: "", filePath: "assets/Top50hindi/Woh Jo Kahan Tha (DJJOhAL.Com).mp3"),
    ];

  List<Song> get _filteredSongs {
    if (_search.isEmpty) return _allSongs;
    return _allSongs.where((song) => song.title.toLowerCase().contains(_search.toLowerCase())).toList();
  }

  void _playNext() {
    if (_currentSong == null) return;
    final currentIndex = _allSongs.indexOf(_currentSong!);
    final nextIndex = (currentIndex + 1) % _allSongs.length;
    _playSong(_allSongs[nextIndex]);
  }

  void _playPrevious() {
    if (_currentSong == null) return;
    final currentIndex = _allSongs.indexOf(_currentSong!);
    final prevIndex = (currentIndex - 1 + _allSongs.length) % _allSongs.length;
    _playSong(_allSongs[prevIndex]);
  }

  Future<void> _playSong(Song song) async {
    if (_currentSong == song && _isPlaying) {
      await _player.pause();
      setState(() => _isPlaying = false);
    } else {
      await _player.stop();
      try {
        await _player.setAsset(song.filePath);
        await _player.play();
        setState(() {
          _currentSong = song;
          _isPlaying = true;
        });
      } catch (e) {
        // keep simple error reporting; web can fail on unsupported encodings
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error playing song: $e')));
      }
    }
  }


  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("🎵 Music Player", style: TextStyle(color: Colors.white)),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.account_circle, color: Theme.of(context).colorScheme.primary),
          )
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          return Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Album Cover
                    Container(
                      width: isWide ? 200 : 120,
                      height: isWide ? 200 : 120,
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.album,
                        color: Theme.of(context).colorScheme.primary,
                        size: isWide ? 80 : 50,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Album Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Top 50 Hindi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isWide ? 32 : 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Various Artists • ${_allSongs.length} songs',
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: isWide ? 16 : 14,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => _playSong(_allSongs.first),
                            icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                            label: Text(_isPlaying ? 'Pause' : 'Play'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search songs...',
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                    onChanged: (value) => setState(() => _search = value),
                  ),
                ),
              ),
              // Song List Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    SizedBox(width: 40, child: Text('#', style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.bold))),
                    const SizedBox(width: 16),
                    Expanded(child: Text('Title', style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.bold))),
                    SizedBox(width: 80, child: Text('Duration', style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.bold))),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              // Song List
              Expanded(
                child: _filteredSongs.isEmpty
                    ? Center(child: Text('No songs found.', style: TextStyle(color: Colors.grey[500])))
                    : ListView.builder(
                        itemCount: _filteredSongs.length,
                        itemBuilder: (context, index) {
                          final song = _filteredSongs[index];
                          return SongTile(
                            song: song,
                            isPlaying: _currentSong == song && _isPlaying,
                            onTap: () => _playSong(song),
                            trackNumber: index + 1,
                          );
                        },
                      ),
              ),
              // Bottom Player
              if (_currentSong != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    border: Border(top: BorderSide(color: Colors.grey[800]!, width: 1)),
                  ),
                  child: StreamBuilder<Duration>(
                    stream: _player.positionStream,
                    builder: (context, snapPos) {
                      final position = snapPos.data ?? Duration.zero;
                      return StreamBuilder<Duration?>(
                        stream: _player.durationStream,
                        builder: (context, snapDur) {
                          final duration = snapDur.data ?? Duration.zero;
                          double progress = 0;
                          if (duration.inMilliseconds > 0) {
                            progress = position.inMilliseconds / duration.inMilliseconds;
                          }
                          String twoDigits(int n) => n.toString().padLeft(2, '0');
                          String format(Duration d) {
                            final m = twoDigits(d.inMinutes.remainder(60));
                            final s = twoDigits(d.inSeconds.remainder(60));
                            return "${d.inHours > 0 ? '${twoDigits(d.inHours)}:' : ''}$m:$s";
                          }
                          return Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[800],
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Icon(Icons.music_note, color: Theme.of(context).colorScheme.primary),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _currentSong!.title,
                                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          _currentSong!.artist.isEmpty ? 'Unknown Artist' : _currentSong!.artist,
                                          style: TextStyle(color: Colors.grey[400]),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(Icons.skip_previous, color: Colors.white),
                                        onPressed: _playPrevious,
                                      ),
                                      IconButton(
                                        icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Theme.of(context).colorScheme.primary),
                                        onPressed: () => _playSong(_currentSong!),
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.skip_next, color: Colors.white),
                                        onPressed: _playNext,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Slider(
                                activeColor: Theme.of(context).colorScheme.primary,
                                inactiveColor: Colors.grey[700],
                                value: progress.clamp(0.0, 1.0),
                                onChanged: (v) async {
                                  if (duration.inMilliseconds > 0) {
                                    final pos = Duration(milliseconds: (v * duration.inMilliseconds).round());
                                    await _player.seek(pos);
                                  }
                                },
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(format(position), style: TextStyle(color: Colors.grey[400])),
                                  Text(format(duration), style: TextStyle(color: Colors.grey[400])),
                                ],
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
