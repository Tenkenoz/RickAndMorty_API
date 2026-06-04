import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/rickandmorty_viewmodel.dart';
import '../widget/organismos/seccion_contenido_personajes.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<RickAndMortyViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Personajes Rick and Morty"),
      ),
      body: SeccionContenidoPersonajes(
        isLoading: vm.loading,
        errorMessage: vm.errorMessage,
        characters: vm.characters,
        onRefresh: () => vm.loadCharacters(),
        onSelected: (character) {
          Navigator.pushNamed(
            context,
            AppRoutes.detail,
            arguments: character,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => vm.loadCharacters(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
