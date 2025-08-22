class RelatedMovieModel {
  final String backdropPath;
  final int id;
  final String title;
  final String originalTitle;
  final List<String> overview;
  final String posterPath;
  final String mediaType;
  final bool adult;
  final String originalLanguage;
  final List<int> genreIds;
  final double popularity;
  final String releaseDate;
  final bool video;
  final double voteAverage;
  final int voteCount;

  RelatedMovieModel({
    required this.backdropPath,
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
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

  factory RelatedMovieModel.fromJson(Map<String, dynamic> json) {
    return RelatedMovieModel(
      backdropPath: json["backdrop_path"],
      id: json["id"],
      title: json["title"],
      originalTitle: json["original_title"],
      overview: List<String>.from(json["overview"].map((x) => x)),
      posterPath: json["poster_path"],
      mediaType: json["media_type"],
      adult: json["adult"],
      originalLanguage: json["original_language"],
      genreIds: List<int>.from(json["genre_ids"].map((x) => x)),
      popularity: (json["popularity"] as num).toDouble(),
      releaseDate: json["release_date"],
      video: json["video"],
      voteAverage: (json["vote_average"] as num).toDouble(),
      voteCount: json["vote_count"],
    );
  }

  Map<String, dynamic> toJson() => {
    "backdrop_path": backdropPath,
    "id": id,
    "title": title,
    "original_title": originalTitle,
    "overview": List<dynamic>.from(overview.map((x) => x)),
    "poster_path": posterPath,
    "media_type": mediaType,
    "adult": adult,
    "original_language": originalLanguage,
    "genre_ids": List<dynamic>.from(genreIds.map((x) => x)),
    "popularity": popularity,
    "release_date": releaseDate,
    "video": video,
    "vote_average": voteAverage,
    "vote_count": voteCount,
  };
}
