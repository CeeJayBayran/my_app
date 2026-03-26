import 'package:flutter/material.dart';

class PlayerView extends StatefulWidget {
  const PlayerView({super.key});
  @override
  State<PlayerView> createState() => _PlayerViewState();
}

class _PlayerViewState extends State<PlayerView> {
  double _val = 0.35;
  bool _play = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Material(
        color: Colors.transparent,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 320,
                  width: 320,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(Icons.music_video_rounded, size: 100, color: Colors.white10),
                ),
                const SizedBox(height: 35),
                const Text(
                  "Currently Playing",
                  style: TextStyle(color: Colors.redAccent, fontSize: 11, letterSpacing: 1.2),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Chop Suey!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const Text(
                  "System of a Down",
                  style: TextStyle(color: Colors.white60, fontSize: 16),
                ),
                const SizedBox(height: 40),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    thumbColor: Colors.redAccent,
                    activeTrackColor: Colors.redAccent,
                    inactiveTrackColor: Colors.white12,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                  ),
                  child: Slider(
                    value: _val,
                    onChanged: (v) => setState(() => _val = v),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("1:22", style: TextStyle(fontSize: 12, color: Colors.white38)),
                      Text("3:30", style: TextStyle(fontSize: 12, color: Colors.white38))
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(Icons.shuffle, size: 24, color: Colors.redAccent),
                    const Icon(Icons.skip_previous_rounded, size: 45, color: Colors.white),
                    GestureDetector(
                      onTap: () => setState(() => _play = !_play),
                      child: Icon(
                        _play ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                        size: 85,
                        color: Colors.white,
                      ),
                    ),
                    const Icon(Icons.skip_next_rounded, size: 45, color: Colors.white),
                    const Icon(Icons.repeat_rounded, size: 24, color: Colors.redAccent),
                  ],
                ),
                const SizedBox(height: 40),
                Container(
                  width: 350,
                  height: 110,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Text(
                      "I don't think you trust...\nIn, my, self-righteous suicide",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15, height: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}