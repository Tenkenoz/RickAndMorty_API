import '../entities/rickandmorty.dart';
import '../../data/repositories/rickandmortyRepositoryImpl.dart';

class GetRickAndMortyUseCase {
  final RickAndMortyRepositoryImpl repository;

  GetRickAndMortyUseCase(this.repository);

  Future<List<RickAndMorty>> call() {
    return repository.getCharacters(page: 1);
  }
}
