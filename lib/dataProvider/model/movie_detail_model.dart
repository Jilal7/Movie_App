import 'package:hive/hive.dart';

part 'movie_detail_model.g.dart';

@HiveType(typeId: 0)
class MovieDetailModel {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String tagline;

  @HiveField(3)
  final String releaseDate;

  @HiveField(4)
  final int runtime;

  @HiveField(5)
  final double rating;

  @HiveField(6)
  final String synopsis;

  @HiveField(7)
  final String posterUrl;

  @HiveField(8)
  final String backdropUrl;

  @HiveField(9)
  final List<String> genres;

  @HiveField(10)
  final String? trailerUrl;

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
      rating: (json['rating'] as num).toDouble(),
      synopsis: json['synopsis'],
      posterUrl: json['poster_url'],
      backdropUrl: json['backdrop_url'],
      trailerUrl: json['trailer_url'],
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
