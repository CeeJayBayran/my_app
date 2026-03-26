import 'package:flutter/material.dart';

class CollectionView extends StatefulWidget {
  const CollectionView({super.key});
  @override
  State<CollectionView> createState() => _CollectionViewState();
}

class _CollectionViewState extends State<CollectionView> {

  final List<Map<String, String>> _songs = [
    {"title": "Replay", "artist": "Iyaz ft. Flo Rida"},
    {"title": "Chop Suey!", "artist": "System of a Down"},
    {"title": "Toxicity", "artist": "System of a Down"},
    {"title": "Helena", "artist": "My Chemical Romance"},
    {"title": "Leave Out All The Rest", "artist": "Linkin Park"},
    {"title": "Enter Sandman", "artist": "Metallica"},
    {"title": "Hate That I Love You", "artist": "Rihanna ft. Ne-Yo"},
    {"title": "I Want It That Way", "artist": "Backstreet Boys"},
  ];

  List<Map<String, String>> _results = [];

  @override
  void initState() {
    _results = _songs;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000), 
      appBar: AppBar(
        title: const Text(
          "MY COLLECTION",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: 1.2),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              onChanged: (v) => setState(() {
                _results = _songs
                    .where((s) =>
                        s['title']!.toLowerCase().contains(v.toLowerCase()) ||
                        s['artist']!.toLowerCase().contains(v.toLowerCase()))
                    .toList();
              }),
              decoration: InputDecoration(
                hintText: "Search in Library...",
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF1A1A1A), // Darker grey search bar
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        
          Expanded(
            child: ListView.builder(
              itemCount: _results.length,
              padding: const EdgeInsets.only(bottom: 20),
              itemBuilder: (context, i) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF121212),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  leading: const Icon(Icons.music_note, color: Colors.redAccent, size: 28),
                  title: Text(
                    _results[i]['title']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    _results[i]['artist']!,
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                 
                  trailing: const Icon(Icons.check, color: Colors.green, size: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}