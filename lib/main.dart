import 'package:flutter/material.dart';
import 'pages/discover_view.dart';
import 'pages/collection_view.dart';
import 'pages/player_view.dart';
import 'pages/artist_view.dart';
import 'pages/settings_view.dart';

void main() => runApp(const VibeStreamApp());

class VibeStreamApp extends StatelessWidget {
  const VibeStreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        primaryColor: Colors.redAccent,
        colorScheme: const ColorScheme.dark(primary: Colors.redAccent),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const DiscoverView(),
    const CollectionView(),
    const PlayerView(),
    const ArtistView(),
    const SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.white30,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: "DISCOVER"),
          BottomNavigationBarItem(icon: Icon(Icons.library_music_rounded), label: "COLLECTION"),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_fill_rounded), label: "PLAYER"),
          BottomNavigationBarItem(icon: Icon(Icons.star_rounded), label: "ARTIST"),
          BottomNavigationBarItem(icon: Icon(Icons.tune_rounded), label: "CONFIG"),
        ],
      ),
    );
  }
}