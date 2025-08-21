import 'package:dio/dio.dart';
import 'package:task11/dataProvider/model/cast_response_model.dart';

import '../dataProvider/model/cast_model.dart';
import '../dataProvider/model/movie_detail_model.dart';
import '../dataProvider/model/movies_response_model.dart';
import '../dataProvider/model/related_movie_response_model.dart';
import '../dataProvider/network/network_api_client.dart';
import 'data_manager_imp.dart';

class DataManager implements DataManagerImp {
  final NetworkApiClient _networkApiClient;

  DataManager({required NetworkApiClient networkApiClient})
    : _networkApiClient = networkApiClient;

  @override
  Future<MoviesResponseModel> getMovies() async {
    try {
      return await _networkApiClient.getMovies();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MovieDetailModel> getMovieDetail(int movieId) async {
    try {
      final response = await _networkApiClient.getMovieDetail(movieId);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CastResponse> getMovieCast(int movieId) async {
    try {
      final response = await _networkApiClient.getMovieCast(movieId);
      return response;
    } catch (e, s) {
      print("Error in getMovieCast: $e");
      print("StackTrace: $s");
      rethrow;
    }
  }

  @override
  Future<RelatedMoviesResponseModel> getRelatedMovies() async {
    try {
      final response = await _networkApiClient.getRelatedMovies();
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
