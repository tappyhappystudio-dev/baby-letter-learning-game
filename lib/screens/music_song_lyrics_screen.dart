import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class MusicSongLyricsScreen extends StatefulWidget {
  const MusicSongLyricsScreen({Key? key}) : super(key: key);

  @override
  State<MusicSongLyricsScreen> createState() => _MusicSongLyricsScreenState();
}

class _MusicSongLyricsScreenState extends State<MusicSongLyricsScreen> {
  late AudioPlayer _audioPlayer;
  bool isPlaying = false;

  final List<Map<String, String>> lyrics = [
    {'syllables': 'Ꭰ  Ꭱ  Ꭲ  Ꭳ  Ꭴ  Ꭵ', 'roman': 'a  e  i  o  u  v'},
    {'syllables': 'Ꭶ  Ꭸ  Ꭹ  Ꭺ  Ꭻ  Ꭼ', 'roman': 'ga  ge  gi  go  gu  gv'},
    {'syllables': 'Ꭽ  Ꭾ  Ꭿ  Ꮀ  Ꮁ  Ꮂ', 'roman': 'ha  he  hi  ho  hu  hv'},
    {'syllables': 'Ꮃ  Ꮄ  Ꮅ  Ꮆ  Ꮇ  Ꮈ', 'roman': 'la  le  li  lo  lu  lv'},
    {'syllables': 'Ꮉ  Ꮊ  Ꮋ  Ꮌ  Ꮍ', 'roman': 'ma  me  mi  mo  mu'},
    {'syllables': 'Ꮎ  Ꮑ  Ꮒ  Ꮓ  Ꮔ  Ꮕ', 'roman': 'na  ne  ni  no  nu  nv'},
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      await _audioPlayer.setSource(AssetSource('audio/cherokee_syllabary_song.mp3'));
    } catch (e) {
      debugPrint("Audio load error: $e");
    }
  }

  void _togglePlay() async {
    try {
      if (isPlaying) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.play(AssetSource('audio/cherokee_syllabary_song.mp3'));
      }
      setState(() {
        isPlaying = !isPlaying;
      });
    } catch (e) {
      debugPrint("Playback error: $e");
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cherokee Syllabary Song 🎵'),
        backgroundColor: Colors.redAccent,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/music_song_lyrics_background.png'),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
          gradient: LinearGradient(
            colors: [Colors.red.shade100, Colors.pink.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            // Music Controls Card
            Expanded(
              flex: 1,
              child: Container(
                margin: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.redAccent, width: 4),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.music_note, size: 100, color: Colors.redAccent),
                    const SizedBox(height: 10),
                    const Text(
                      'Sing Along!',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 30),
                    IconButton(
                      iconSize: 72,
                      icon: Icon(isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled),
                      color: Colors.redAccent,
                      onPressed: _togglePlay,
                    )
                  ],
                ),
              ),
            ),
            // Scrolling Lyrics view
            Expanded(
              flex: 2,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                itemCount: lyrics.length,
                itemBuilder: (context, idx) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.amberAccent, width: 3),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          lyrics[idx]['syllables']!,
                          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.indigo),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          lyrics[idx]['roman']!,
                          style: const TextStyle(fontSize: 20, color: Colors.black54, letterSpacing: 4),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
