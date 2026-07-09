import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'spelling_screen.dart';
import 'matching_screen.dart';
import 'find_syllabary_screen.dart';
import 'tracing_screen.dart';
import 'music_song_lyrics_screen.dart';
import '../puzzle_syllabary_screen.dart'; // Rooted in lib/ directly as requested

class SelectorScreen extends StatefulWidget {
  const SelectorScreen({Key? key}) : super(key: key);

  @override
  State<SelectorScreen> createState() => _SelectorScreenState();
}

class _SelectorScreenState extends State<SelectorScreen> {
  late AudioPlayer _bgmPlayer;

  @override
  void initState() {
    super.initState();
    _bgmPlayer = AudioPlayer();
    _playBackgroundMusic();
  }

  Future<void> _playBackgroundMusic() async {
    try {
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgmPlayer.play(AssetSource('audio/rainy_day_games.mp3'));
      await _bgmPlayer.setVolume(0.4);
    } catch (e) {
      debugPrint("BGM Load Error: Assets might be missing yet! Safe fallback active. $e");
    }
  }

  @override
  void dispose() {
    _bgmPlayer.dispose();
    super.dispose();
  }

  Widget _buildGameButton({
    required String assetPath,
    required String fallbackLabel,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(
            assetPath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Gorgeous fallback button styled with Tappy Happy Studio aesthetics
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withRed(200)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white, width: 4),
                ),
                alignment: Alignment.center,
                child: Text(
                  fallbackLabel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(2, 2)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/space_selector_screen_background.png'),
            fit: BoxFit.cover,
            onError: (err, stack) {
              debugPrint("Background load error: $err");
            },
          ),
          gradient: const LinearGradient(
            colors: [Colors.indigo, Colors.purple],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header Title
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.star, color: Colors.yellow, size: 36),
                    const SizedBox(width: 10),
                    Text(
                      "Cherokee Syllabary Learning Game!",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellowAccent,
                        shadows: [
                          Shadow(color: Colors.blue.shade900, blurRadius: 10, offset: const Offset(2, 2)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.star, color: Colors.yellow, size: 36),
                  ],
                ),
              ),
              // Menu Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  padding: const EdgeInsets.all(16),
                  childAspectRatio: 1.4,
                  children: [
                    _buildGameButton(
                      assetPath: 'assets/buttons/spelling_button.png',
                      fallbackLabel: '✍️ Spelling',
                      color: Colors.orange,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpellingScreen())),
                    ),
                    _buildGameButton(
                      assetPath: 'assets/buttons/matching_button.png',
                      fallbackLabel: '🧩 Matching',
                      color: Colors.blue,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MatchingScreen())),
                    ),
                    _buildGameButton(
                      assetPath: 'assets/buttons/find_syllabary_button.png',
                      fallbackLabel: '🔍 Find Syllabary',
                      color: Colors.green,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FindSyllabaryScreen())),
                    ),
                    _buildGameButton(
                      assetPath: 'assets/buttons/tracing_background.png',
                      fallbackLabel: '🎨 Tracing',
                      color: Colors.pink,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TracingScreen())),
                    ),
                    _buildGameButton(
                      assetPath: 'assets/buttons/music_song_lyrics_button.png',
                      fallbackLabel: '🎵 Music & Lyrics',
                      color: Colors.redAccent,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MusicSongLyricsScreen())),
                    ),
                    _buildGameButton(
                      assetPath: 'assets/buttons/puzzle_syllabary_button.png',
                      fallbackLabel: '🧩 Syllabary Puzzle',
                      color: Colors.teal,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PuzzleSyllabaryScreen())),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
