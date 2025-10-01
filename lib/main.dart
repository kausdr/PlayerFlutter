import 'package:flutter/material.dart';
import 'screens/player_screen.dart';

void main() {
  runApp(const MusicPlayerApp());
}

class MusicPlayerApp extends StatelessWidget {
  const MusicPlayerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Player de Música Acessível',
      theme: ThemeData.dark(),
      home: const PlayerScreen(),
    );
  }
}
