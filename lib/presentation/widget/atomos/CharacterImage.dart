import 'package:flutter/material.dart';

class CharacterImage extends StatelessWidget {
  final int id;
  final String imageUrl;

  const CharacterImage({
    super.key,
    required this.id,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Hero(
        tag: id,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 50),
        ),
      ),
    );
  }
}
