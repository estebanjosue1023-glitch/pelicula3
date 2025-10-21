import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieProvider extends ChangeNotifier {
  final List<Movie> _allMovies = [];
  final List<Movie> _favorites = [];
  String _search = '';

  List<Movie> get movies {
    if (_search.isEmpty) return _allMovies;
    return _allMovies
        .where((m) => m.title.toLowerCase().contains(_search.toLowerCase()))
        .toList();
  }

  List<Movie> get favorites => _favorites;

  void loadLocalMovies() {
    _allMovies.addAll([
      Movie(
        id: 1,
        title: "Inception",
        poster: "https://m.media-amazon.com/images/I/81p+xe8cbnL._AC_SL1500_.jpg",
        overview: "Un ladrón que roba secretos a través de los sueños...",
        rating: 8.8,
        year: "2010",
        genres: ["Acción", "Ciencia Ficción"],
      ),
      Movie(
        id: 2,
        title: "Interstellar",
        poster: "https://m.media-amazon.com/images/I/71n58aT9C0L._AC_SL1200_.jpg",
        overview: "Un grupo de exploradores viaja a través de un agujero de gusano...",
        rating: 8.6,
        year: "2014",
        genres: ["Drama", "Aventura", "Ciencia Ficción"],
      ),
      Movie(
        id: 3,
        title: "The Dark Knight",
        poster: "https://i.blogs.es/f576d8/otro-20poster-20de-20dark-20knight/1366_2000.jpg",
        overview: "Batman enfrenta a su mayor enemigo: el Joker.",
        rating: 9.0,
        year: "2008",
        genres: ["Acción", "Crimen"],
      ),
    ]);
    notifyListeners();
  }

  void searchMovies(String query) {
    _search = query;
    notifyListeners();
  }

  void toggleFavorite(Movie movie) {
    if (_favorites.contains(movie)) {
      _favorites.remove(movie);
    } else {
      _favorites.add(movie);
    }
    notifyListeners();
  }

  bool isFavorite(Movie movie) => _favorites.contains(movie);
}
