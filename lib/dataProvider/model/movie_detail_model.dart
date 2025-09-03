import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_detail_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable(explicitToJson: true)
class MovieDetails {
  @HiveField(0)
  final bool adult;

  @HiveField(1)
  @JsonKey(name: "backdrop_path")
  final String? backdropPath;

  @HiveField(2)
  final int budget;

  @HiveField(3)
  final List<Genre> genres;

  @HiveField(4)
  final String? homepage;

  @HiveField(5)
  final int id;

  @HiveField(6)
  @JsonKey(name: "imdb_id")
  final String? imdbId;

  @HiveField(7)
  @JsonKey(name: "origin_country")
  final List<String> originCountry;

  @HiveField(8)
  @JsonKey(name: "original_language")
  final String originalLanguage;

  @HiveField(9)
  @JsonKey(name: "original_title")
  final String originalTitle;

  @HiveField(10)
  final String overview;

  @HiveField(11)
  final double popularity;

  @HiveField(12)
  @JsonKey(name: "poster_path")
  final String? posterPath;

  @HiveField(13)
  @JsonKey(name: "production_companies")
  final List<ProductionCompany> productionCompanies;

  @HiveField(14)
  @JsonKey(name: "production_countries")
  final List<ProductionCountry> productionCountries;

  @HiveField(15)
  @JsonKey(name: "release_date")
  final String releaseDate;

  @HiveField(16)
  final int revenue;

  @HiveField(17)
  final int runtime;

  @HiveField(18)
  @JsonKey(name: "spoken_languages")
  final List<SpokenLanguage> spokenLanguages;

  @HiveField(19)
  final String status;

  @HiveField(20)
  final String tagline;

  @HiveField(21)
  final String title;

  @HiveField(22)
  final bool video;

  @HiveField(23)
  @JsonKey(name: "vote_average")
  final double voteAverage;

  @HiveField(24)
  @JsonKey(name: "vote_count")
  final int voteCount;

  MovieDetails({
    required this.adult,
    required this.backdropPath,
    required this.budget,
    required this.genres,
    required this.homepage,
    required this.id,
    required this.imdbId,
    required this.originCountry,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.productionCompanies,
    required this.productionCountries,
    required this.releaseDate,
    required this.revenue,
    required this.runtime,
    required this.spokenLanguages,
    required this.status,
    required this.tagline,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$MovieDetailsToJson(this);
}

@HiveType(typeId: 1)
@JsonSerializable()
class Genre {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) => _$GenreFromJson(json);

  Map<String, dynamic> toJson() => _$GenreToJson(this);
}

@HiveType(typeId: 2)
@JsonSerializable()
class ProductionCompany {
  @HiveField(0)
  final int id;

  @HiveField(1)
  @JsonKey(name: "logo_path")
  final String? logoPath;

  @HiveField(2)
  final String name;

  @HiveField(3)
  @JsonKey(name: "origin_country")
  final String originCountry;

  ProductionCompany({
    required this.id,
    required this.logoPath,
    required this.name,
    required this.originCountry,
  });

  factory ProductionCompany.fromJson(Map<String, dynamic> json) =>
      _$ProductionCompanyFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionCompanyToJson(this);
}

@HiveType(typeId: 3)
@JsonSerializable()
class ProductionCountry {
  @HiveField(0)
  @JsonKey(name: "iso_3166_1")
  final String iso31661;

  @HiveField(1)
  final String name;

  ProductionCountry({required this.iso31661, required this.name});

  factory ProductionCountry.fromJson(Map<String, dynamic> json) =>
      _$ProductionCountryFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionCountryToJson(this);
}

@HiveType(typeId: 4)
@JsonSerializable()
class SpokenLanguage {
  @HiveField(0)
  @JsonKey(name: "english_name")
  final String englishName;

  @HiveField(1)
  @JsonKey(name: "iso_639_1")
  final String iso6391;

  @HiveField(2)
  final String name;

  SpokenLanguage({
    required this.englishName,
    required this.iso6391,
    required this.name,
  });

  factory SpokenLanguage.fromJson(Map<String, dynamic> json) =>
      _$SpokenLanguageFromJson(json);

  Map<String, dynamic> toJson() => _$SpokenLanguageToJson(this);
}
