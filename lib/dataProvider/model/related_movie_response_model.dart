import 'package:task11/dataProvider/model/related_movie_model.dart';

class RelatedMoviesResponseModel {
  final int page;
  final int totalPages;
  final int totalResults;
  final List<RelatedMovieModel> results; // ← Correct

  RelatedMoviesResponseModel({
    required this.page,
    required this.totalPages,
    required this.totalResults,
    required this.results,
  });

  factory RelatedMoviesResponseModel.fromJson(Map<String, dynamic> json) {
    return RelatedMoviesResponseModel(
      page: json["page"],
      totalPages: json["total_pages"],
      totalResults: json["total_results"],
      results: List<RelatedMovieModel>.from(
        json["results"].map((x) => RelatedMovieModel.fromJson(x)), // ← Correct
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    "page": page,
    "total_pages": totalPages,
    "total_results": totalResults,
    "results": List<dynamic>.from(results.map((x) => x.toJson())),
  };
}
