import 'package:flutter/material.dart';

class PlaybackControls extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const PlaybackControls({
    Key? key,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onNext,
    required this.onPrevious,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Semantics(
          button: true,
          label: 'Faixa anterior',
          child: IconButton(
            iconSize: 48,
            color: Colors.white,
            icon: const Icon(Icons.skip_previous),
            onPressed: onPrevious,
          ),
        ),
        Semantics(
          button: true,
          label: isPlaying ? 'Pausar' : 'Reproduzir',
          child: IconButton(
            iconSize: 64,
            color: Colors.green,
            icon: Icon(isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled),
            onPressed: onPlayPause,
          ),
        ),
        Semantics(
          button: true,
          label: 'Próxima faixa',
          child: IconButton(
            iconSize: 48,
            color: Colors.white,
            icon: const Icon(Icons.skip_next),
            onPressed: onNext,
          ),
        ),
      ],
    );
  }
}
