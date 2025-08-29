import 'package:json_annotation/json_annotation.dart';

part 'movie_model.g.dart';

@JsonSerializable()
class MovieModel {
  final bool adult;

  @JsonKey(name: "backdrop_path")
  final String? backdropPath;

  final int id;
  final String title;

  @JsonKey(name: "original_title")
  final String originalTitle;

  final String overview;

  @JsonKey(name: "poster_path")
  final String? posterPath;

  @JsonKey(name: "media_type")
  final String? mediaType;

  @JsonKey(name: "original_language")
  final String originalLanguage;

  @JsonKey(name: "genre_ids")
  final List<int> genreIds;

  @JsonKey(name: "popularity", defaultValue: 0.0)
  final double popularity;

  @JsonKey(name: "release_date")
  final String? releaseDate;

  final bool video;

  @JsonKey(name: "vote_average", defaultValue: 0.0)
  final double voteAverage;

  @JsonKey(name: "vote_count", defaultValue: 0)
  final int voteCount;

  MovieModel({
    required this.adult,
    this.backdropPath,
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    this.posterPath,
    this.mediaType,
    required this.originalLanguage,
    required this.genreIds,
    this.popularity = 0.0,
    this.releaseDate,
    required this.video,
    this.voteAverage = 0.0,
    this.voteCount = 0,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) =>
      _$MovieModelFromJson(json);

  Map<String, dynamic> toJson() => _$MovieModelToJson(this);
}
