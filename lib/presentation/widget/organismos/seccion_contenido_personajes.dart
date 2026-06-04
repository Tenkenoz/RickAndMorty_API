import 'package:flutter/material.dart';
import '../../../domain/entities/rickandmorty.dart';
import '../moleculas/estado_error.dart';
import 'rickandmorty_list.dart';

class SeccionContenidoPersonajes extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final List<RickAndMorty> characters;
  final VoidCallback onRefresh;
  final Function(RickAndMorty) onSelected;

  const SeccionContenidoPersonajes({
    super.key,
    required this.isLoading,
    this.errorMessage,
    required this.characters,
    required this.onRefresh,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (errorMessage != null) {
      return EstadoError(
        mensaje: errorMessage!, 
        onReintentar: onRefresh
      );
    }

    if (characters.isEmpty) {
      return const Center(
        child: Text("No hay personajes disponibles"),
      );
    }

    return RickAndMortyList(
      characters: characters,
      onCharacterSelected: onSelected,
    );
  }
}
