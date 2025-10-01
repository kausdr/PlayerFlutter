import 'package:flutter/material.dart';

class LikeButton extends StatelessWidget {
  final bool isLiked;
  final VoidCallback onToggle;

  const LikeButton({Key? key, required this.isLiked, required this.onToggle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: isLiked ? 'Gostei' : 'Gostar',
      child: IconButton(
        iconSize: 48,
        color: isLiked ? Colors.red : Colors.white,
        icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border),
        onPressed: onToggle,
      ),
    );
  }
}
