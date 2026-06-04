import 'package:http/http.dart' as http;
import "dart:convert";
import '../models/rickandmortyModel.dart';

class RickAndMortyApiDataSource {
  final String baseUrl = "https://rickandmortyapi.com/api/character";

  Future<List<RickAndMortyModel>> fetchCharacters(int page) async {
    final url = Uri.parse("$baseUrl?page=$page");
    final resp = await http.get(url);

    if (resp.statusCode != 200) {
      throw Exception("Error al cargar los personajes");
    }

    final data = jsonDecode(resp.body);
    final List result = data["results"];
    return result.map((e) => RickAndMortyModel.fromJson(e)).toList();
  }
}
