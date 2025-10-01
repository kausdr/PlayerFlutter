import 'package:flutter/material.dart';
import '../models/music.dart';
import '../widgets/album_art.dart';
import '../widgets/music_info.dart';
import '../widgets/progress_slider.dart';
import '../widgets/playback_controls.dart';
import '../widgets/like_button.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({Key? key}) : super(key: key);

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final Music currentMusic = Music(
    title: 'Making The Bed',
    artist: 'Olivia Rodrigo',
    albumArtPath: 'assets/images/gutsalbum.jpg',
  );

  bool isPlaying = false;
  bool isLiked = false;
  double progress = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              AlbumArt(imagePath: currentMusic.albumArtPath),
              const SizedBox(height: 20),
              MusicInfo(title: currentMusic.title, artist: currentMusic.artist),
              const SizedBox(height: 20),
              ProgressSlider(
                progress: progress,
                onChanged: (value) => setState(() => progress = value),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PlaybackControls(
                    isPlaying: isPlaying,
                    onPlayPause: () => setState(() => isPlaying = !isPlaying),
                    onNext: () {},
                    onPrevious: () {},
                  ),
                  LikeButton(
                    isLiked: isLiked,
                    onToggle: () => setState(() => isLiked = !isLiked),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
