import 'package:flutter/material.dart';
import '../../../domain/entities/rickandmorty.dart';
import '../atomos/CharacterImage.dart';
import '../atomos/CharacterInfo.dart';

class RickAndMortyItem extends StatelessWidget {
  final RickAndMorty character;
  final VoidCallback onTap;

  const RickAndMortyItem({
    super.key,
    required this.character,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CharacterImage(
              id: character.id,
              imageUrl: character.image,
            ),
            CharacterInfo(
              name: character.name,
              status: character.status,
              species: character.species,
            ),
          ],
        ),
      ),
    );
  }
}
