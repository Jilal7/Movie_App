import 'package:json_annotation/json_annotation.dart';
import 'package:task11/dataProvider/model/related_movie_model.dart';

part 'related_movie_response_model.g.dart';

@JsonSerializable()
class RelatedMovieResponseModel {
  final int page;
  @JsonKey(name: "total_pages")
  final int totalPages;
  @JsonKey(name: "total_results")
  final int totalResults;
  final List<RelatedMovieModel> results;

  RelatedMovieResponseModel({
    required this.page,
    required this.totalPages,
    required this.totalResults,
    required this.results,
  });

  factory RelatedMovieResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RelatedMovieResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RelatedMovieResponseModelToJson(this);
}
