import 'package:flutter/material.dart';

class DiscoverView extends StatelessWidget {
  const DiscoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Hello, Bayran", style: TextStyle(color: Colors.grey, fontSize: 14)),
              const Text("EXPLORE NEW SOUNDS", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
              const SizedBox(height: 30),
              const Text("TOP CHARTS", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.redAccent)),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildAlbum("Metal Mix", "Slipknot", Colors.red.shade900),
                    _buildAlbum("Grunge Era", "Nirvana", Colors.blueGrey.shade800),
                    _buildAlbum("Nu-Metal", "Linkin Park", Colors.grey.shade900),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const Text("FEATURED PLAYLISTS", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.redAccent)),
              const SizedBox(height: 15),
              _buildPlaylistTile("Night Drive Anthems", "42 Tracks"),
              _buildPlaylistTile("Gym Motivation 2026", "15 Tracks"),
              _buildPlaylistTile("Study & Focus Mono", "30 Tracks"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlbum(String title, String artist, Color color) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150, width: 150,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.album, size: 50, color: Colors.white10),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(artist, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildPlaylistTile(String t, String s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          const Icon(Icons.queue_music, color: Colors.redAccent),
          const SizedBox(width: 15),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(s, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ]),
        ],
      ),
    );
  }
}