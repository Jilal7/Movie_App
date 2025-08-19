import 'package:json_annotation/json_annotation.dart';
import 'movie_model.dart';

part 'movies_response_model.g.dart';

@JsonSerializable()
class MoviesResponseModel {
  final List<MovieModel> popular;
  @JsonKey(name: 'last_month')
  final List<MovieModel> lastMonth;
  @JsonKey(name: 'last_6_month')
  final List<MovieModel> last6Month;

  MoviesResponseModel({
    required this.popular,
    required this.lastMonth,
    required this.last6Month,
  });

  factory MoviesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MoviesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MoviesResponseModelToJson(this);
}
