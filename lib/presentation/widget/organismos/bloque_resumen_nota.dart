import 'package:flutter/material.dart';
import '../../../domain/entities/rickandmorty.dart';
import '../moleculas/fila_resumen.dart';

class BloqueDetalleCharacter extends StatelessWidget {
  final RickAndMorty character;

  const BloqueDetalleCharacter({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FilaResumen(etiqueta: "Nombre", valor: character.name),
        FilaResumen(etiqueta: "Estado", valor: character.status),
        FilaResumen(etiqueta: "Especie", valor: character.species),
        FilaResumen(etiqueta: "ID", valor: character.id.toString()),
      ],
    );
  }
}
