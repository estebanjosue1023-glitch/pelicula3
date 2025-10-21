import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<MovieProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Favoritos")),
      body: prov.favorites.isEmpty
          ? const Center(child: Text("No hay favoritos aún"))
          : ListView.builder(
              itemCount: prov.favorites.length,
              itemBuilder: (context, i) =>
                  MovieTile(movie: prov.favorites[i]),
            ),
    );
  }
}
