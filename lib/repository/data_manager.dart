import 'package:task11/dataProvider/model/cast_response_model.dart';
import '../dataProvider/model/movie_detail_model.dart';
import '../dataProvider/model/movies_response_model.dart';
import '../dataProvider/model/popular_movies_response_model.dart';
import '../dataProvider/model/related_movie_response_model.dart';
import '../dataProvider/network/network_api_client.dart';
import 'data_manager_imp.dart';

class DataManager implements DataManagerImp {
  final NetworkApiClient _networkApiClient;

  DataManager({required NetworkApiClient networkApiClient})
    : _networkApiClient = networkApiClient;

  @override
  Future<MoviesResponseModel> getMovies(int page) async {
    try {
      return await _networkApiClient.getMovies(page);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MovieDetails> getMovieDetail(int movieId) async {
    try {
      return await _networkApiClient.getMovieDetail(movieId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CastResponse> getMovieCast(int movieId) async {
    try {
      return await _networkApiClient.getMovieCast(movieId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PopularMoviesResponseModel> getPopularMovies(int page) async {
    try {
      return await _networkApiClient.getPopularMovies(page);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PopularMoviesResponseModel> getLastMonthMovies(
    String startDate,
    String endDate,
  ) async {
    try {
      return await _networkApiClient.getLastMonthMovies(
        startDate,
        endDate,
        "popularity.desc",
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PopularMoviesResponseModel> getLastSixMonthMovies(
    String startDate,
    String endDate,
  ) async {
    try {
      return await _networkApiClient.getLastSixMonthMovies(
        startDate,
        endDate,
        "popularity.desc",
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RelatedMovieResponseModel> getRelatedMovies(int movieId) async {
    try {
      return await _networkApiClient.getRelatedMovies(movieId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PopularMoviesResponseModel> searchMovies(
    String query,
    int page,
  ) async {
    try {
      return _networkApiClient.searchMovies(query, false, 'en-US', page);
    } catch (e) {
      rethrow;
    }
  }
}
