import 'package:flutter/material.dart';

class MusicInfo extends StatelessWidget {
  final String title;
  final String artist;

  const MusicInfo({Key? key, required this.title, required this.artist}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          artist,
          style: TextStyle(
            color: Colors.grey[300],
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
