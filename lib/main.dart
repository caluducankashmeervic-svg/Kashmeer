import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: Color(0xFFEAEAEA), // Light grey background matching the image
      body: SafeArea(child: SoundBoardPage()),
    ),
  ));
}

class SoundBoardPage extends StatefulWidget {
  const SoundBoardPage({super.key});

  @override
  State<SoundBoardPage> createState() => _SoundBoardPageState();
}

class _SoundBoardPageState extends State<SoundBoardPage> {
  late final AudioPlayer _player;

  // IMPORTANT: Your screenshot truncated some file names with "...".
  // You must replace these placeholders with the EXACT full file names (and extensions) from your folder.
final List<String> soundFiles = [
  'anime-wow-sound-effect.mp3',
  'ayoko-malupiton.mp3',
  'lewis-lewis-lewis-hamilton.mp3',
  'malunggay-pandesal.mp3',
  'movie_1.mp3',
  'nba02.mp3',
  'ngakak-laugh-annoying.mp3',
  'paldooooooo.mp3',
  'relapse-2.mp3',
  'spongebob-fail.mp3',
  'tu-tu-tu-du-max-verstappen.mp3',
  'low-cortisol-song.mp3',
];
  // Colors approximated from your image row by row
  final List<Color> buttonColors = [
    const Color(0xFF7CB342), const Color(0xFF9CCC65), const Color(0xFFAED581), // Greens
    const Color(0xFFD7CCC8), const Color(0xFFFFA726), const Color(0xFFEF6C00), // Tans/Oranges
    const Color(0xFFE53935), const Color(0xFFE57373), const Color(0xFFF48FB1), // Reds/Pinks
    const Color(0xFF81D4FA), const Color(0xFF29B6F6), const Color(0xFF0288D1), // Blues
  ];

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
  }

  // Updated to take the specific file name instead of an integer
  Future<void> _playSound(String fileName) async {
    await _player.stop();
    await _player.play(AssetSource('sounds/$fileName'));
  }

  // Redesigned to look like the rounded squares in your mockup
  Widget _buildKey({required Color color, required String fileName}) {
    return GestureDetector(
      onTap: () => _playSound(fileName),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black87, width: 2), // The dark outline
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(2, 4), // Creates the slight 3D shadow effect
              blurRadius: 4,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // The "SOUND BORED" Header
        const Padding(
          padding: EdgeInsets.only(top: 40.0, bottom: 20.0),
          child: Text(
            'SOUND BORED',
            style: TextStyle(
              fontFamily: 'Courier', // Gives it that monospace/typewriter look
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 4.0,
              color: Colors.black87,
            ),
          ),
        ),

        // The 3x4 Grid (full screen with equal squares)
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(8.0),
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,        // 3 columns
              childAspectRatio: 1.0,    // Perfect square buttons
              crossAxisSpacing: 8,      // Reduced spacing
              mainAxisSpacing: 8,       // Reduced spacing
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              return _buildKey(
                color: buttonColors[index],
                fileName: soundFiles[index],
              );
            },
          ),
        ),
      ],
    );
  }
}