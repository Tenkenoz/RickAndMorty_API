import 'package:flutter/material.dart';
import '../../domain/entities/rickandmorty.dart';
import '../widget/organismos/bloque_resumen_nota.dart';
import '../widget/atomos/botonVolver.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final RickAndMorty? character = ModalRoute.of(context)?.settings.arguments as RickAndMorty?;

    return Scaffold(
      appBar: AppBar(
        title: Text(character?.name ?? "Detalle"),
      ),
      body: character == null 
        ? const Center(child: Text("No se encontró información"))
        : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Image.network(
                    character.image,
                    height: 250,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 100),
                  ),
                ),
                const SizedBox(height: 20),
                BloqueDetalleCharacter(character: character),
                const Spacer(),
                const BotonVolver(),
              ],
            ),
          ),
    );
  }
}
