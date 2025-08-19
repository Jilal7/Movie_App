import 'movie_model.dart';

class MoviesResponseModel {
  final List<MovieModel> popular;
  final List<MovieModel> lastMonth;
  final List<MovieModel> last6Month;

  MoviesResponseModel({
    required this.popular,
    required this.lastMonth,
    required this.last6Month,
  });

  factory MoviesResponseModel.fromJson(Map<String, dynamic> json) {
    return MoviesResponseModel(
      popular:
          (json['popular'] as List).map((e) => MovieModel.fromJson(e)).toList(),
      lastMonth:
          (json['last_month'] as List)
              .map((e) => MovieModel.fromJson(e))
              .toList(),
      last6Month:
          (json['last_6_month'] as List)
              .map((e) => MovieModel.fromJson(e))
              .toList(),
    );
  }
}
