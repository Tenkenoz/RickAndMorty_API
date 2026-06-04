import 'package:flutter/material.dart';
import '../../../domain/entities/rickandmorty.dart';
import '../moleculas/rickandmorty_item.dart';

class RickAndMortyList extends StatelessWidget {
  final List<RickAndMorty> characters;
  final Function(RickAndMorty) onCharacterSelected;

  const RickAndMortyList({
    super.key,
    required this.characters,
    required this.onCharacterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: characters.length,
      itemBuilder: (context, index) {
        final character = characters[index];
        return RickAndMortyItem(
          character: character,
          onTap: () => onCharacterSelected(character),
        );
      },
    );
  }
}
