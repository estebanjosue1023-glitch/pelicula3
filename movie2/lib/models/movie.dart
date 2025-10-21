class Movie {
  final int id;
  final String title;
  final String poster;
  final String overview;
  final double rating;
  final String year;
  final List<String> genres;

  Movie({
    required this.id,
    required this.title,
    required this.poster,
    required this.overview,
    required this.rating,
    required this.year,
    required this.genres,
  });
}
