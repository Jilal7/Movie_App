import 'package:json_annotation/json_annotation.dart';

part 'movie_model.g.dart';

@JsonSerializable()
class MovieModel {
  final int id;
  final String title;
  final String tagline;
  final String overview;
  @JsonKey(name: 'release_date')
  final String releaseDate;
  final int runtime;
  final List<String> genres;
  final double rating;
  @JsonKey(name: 'poster_url')
  final String posterPath;
  @JsonKey(name: 'backdrop_url')
  final String backdropPath;

  MovieModel({
    required this.id,
    required this.title,
    required this.tagline,
    required this.overview,
    required this.releaseDate,
    required this.runtime,
    required this.genres,
    required this.rating,
    required this.posterPath,
    required this.backdropPath,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) =>
      _$MovieModelFromJson(json);

  Map<String, dynamic> toJson() => _$MovieModelToJson(this);
}
