import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/datasource/rickandmortyApiDataSource.dart';
import 'data/repositories/rickandmortyRepositoryImpl.dart';
import 'domain/usecases/getRickAndMortyUsecase.dart';
import 'presentation/viewmodels/rickandmorty_viewmodel.dart';
import 'presentation/routes/app_routes.dart';
import 'presentation/temas/tema_general.dart';

void main() {
  final datasource = RickAndMortyApiDataSource();
  final repository = RickAndMortyRepositoryImpl(datasource);
  final usecase = GetRickAndMortyUseCase(repository);
  
  runApp(MyApp(usecase: usecase));
}

class MyApp extends StatelessWidget {
  final GetRickAndMortyUseCase usecase;
  const MyApp({super.key, required this.usecase});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RickAndMortyViewModel(usecase)..loadCharacters()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Rick and Morty API',
        theme: TemaGeneral.claro,
        initialRoute: AppRoutes.home,
        routes: AppRoutes.routes,
      ),
    );
  }
}
