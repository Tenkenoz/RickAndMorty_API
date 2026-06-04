import '../../domain/entities/rickandmorty.dart';
import '../datasource/rickandmortyApiDataSource.dart';

class RickAndMortyRepositoryImpl {
  final RickAndMortyApiDataSource _dataSource;

  RickAndMortyRepositoryImpl(this._dataSource);

  Future<List<RickAndMorty>> getCharacters({int page = 1}) async {
    return _dataSource.fetchCharacters(page);
  }
}
