import '../../domain/entities/rickandmorty.dart';

class RickAndMortyModel extends RickAndMorty {
  RickAndMortyModel({
    required super.id,
    required super.name,
    required super.status,
    required super.species,
    required super.image,
  });

  factory RickAndMortyModel.fromJson(Map<String, dynamic> json) {
    final id = json["id"] is int ? json["id"] : int.parse(json["id"].toString());
    final imageUrl = "https://rickandmortyapi.com/api/character/avatar/$id.jpeg";

    return RickAndMortyModel(
      id: id,
      name: json['name'],
      status: json['status'],
      species: json['species'],
      image: imageUrl,
    );
  }
}
