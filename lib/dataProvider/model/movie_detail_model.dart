class MovieDetailModel {
  final int id;
  final String title;
  final String tagline;
  final String releaseDate;
  final int runtime; // int instead of String
  final double rating;
  final String synopsis; // match with JSON key
  final String posterUrl;
  final String backdropUrl;
  final List<String> genres;
  final String? trailerUrl; // optional (nullable)

  MovieDetailModel({
    required this.id,
    required this.title,
    required this.tagline,
    required this.releaseDate,
    required this.runtime,
    required this.rating,
    required this.synopsis,
    required this.posterUrl,
    required this.backdropUrl,
    this.trailerUrl,
    required this.genres,
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      id: json['id'],
      title: json['title'],
      tagline: json['tagline'],
      releaseDate: json['release_date'],
      runtime: json['runtime'],
      // correct key
      rating: (json['rating'] as num).toDouble(),
      synopsis: json['synopsis'],
      // correct key
      posterUrl: json['poster_url'],
      backdropUrl: json['backdrop_url'],
      trailerUrl: json['trailer_url'],
      // optional
      genres: List<String>.from(json['genres']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "tagline": tagline,
      "release_date": releaseDate,
      "runtime": runtime,
      "rating": rating,
      "synopsis": synopsis,
      "poster_url": posterUrl,
      "backdrop_url": backdropUrl,
      "trailer_url": trailerUrl,
      "genres": genres,
    };
  }
}
