import 'package:flutter/material.dart';

class AlbumArt extends StatelessWidget {
  final String imagePath;

  const AlbumArt({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Capa do álbum Guts de Olivia Rodrigo',
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          imagePath,
          width: 300,
          height: 300,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
