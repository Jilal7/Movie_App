import 'package:json_annotation/json_annotation.dart';

part 'related_movie_model.g.dart';

@JsonSerializable()
class RelatedMovieModel {
  @JsonKey(name: "backdrop_path", defaultValue: "")
  final String backdropPath;

  final int id;
  final String title;

  @JsonKey(name: "original_title", defaultValue: "")
  final String originalTitle;

  final String overview; // <-- fix here

  @JsonKey(name: "poster_path", defaultValue: "")
  final String posterPath;

  @JsonKey(name: "media_type", defaultValue: "")
  final String mediaType;

  final bool adult;

  @JsonKey(name: "original_language", defaultValue: "")
  final String originalLanguage;

  @JsonKey(name: "genre_ids", defaultValue: [])
  final List<int> genreIds;

  final double popularity;

  @JsonKey(name: "release_date", defaultValue: "")
  final String releaseDate;

  final bool video;

  @JsonKey(name: "vote_average")
  final double voteAverage;

  @JsonKey(name: "vote_count")
  final int voteCount;

  RelatedMovieModel({
    required this.backdropPath,
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview, // fixed
    required this.posterPath,
    required this.mediaType,
    required this.adult,
    required this.originalLanguage,
    required this.genreIds,
    required this.popularity,
    required this.releaseDate,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory RelatedMovieModel.fromJson(Map<String, dynamic> json) =>
      _$RelatedMovieModelFromJson(json);

  Map<String, dynamic> toJson() => _$RelatedMovieModelToJson(this);
}
