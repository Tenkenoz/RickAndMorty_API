import 'package:flutter/material.dart';
import '../../domain/entities/rickandmorty.dart';
import '../../domain/usecases/getRickAndMortyUsecase.dart';

class RickAndMortyViewModel extends ChangeNotifier {
  final GetRickAndMortyUseCase getRickAndMortyUseCase;

  RickAndMortyViewModel(this.getRickAndMortyUseCase);

  List<RickAndMorty> characters = [];
  bool loading = false;
  String? errorMessage;

  Future<void> loadCharacters() async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      characters = await getRickAndMortyUseCase();
      loading = false;
      notifyListeners();
    } catch (e) {
      loading = false;
      errorMessage = "Error al cargar datos: $e";
      notifyListeners();
    }
  }
}
