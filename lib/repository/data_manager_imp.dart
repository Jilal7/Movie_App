import 'package:task11/dataProvider/model/cast_response_model.dart';
import '../dataProvider/model/movie_detail_model.dart';
import '../dataProvider/model/movies_response_model.dart';
import '../dataProvider/model/popular_movies_response_model.dart';
import '../dataProvider/model/related_movie_response_model.dart';

abstract class DataManagerImp {
  Future<MoviesResponseModel> getMovies(int page);

  Future<PopularMoviesResponseModel> getPopularMovies(int page);

  Future<PopularMoviesResponseModel> getLastMonthMovies(
    String startDate,
    String endDate,
  );

  Future<PopularMoviesResponseModel> getLastSixMonthMovies(
    String startDate,
    String endDate,
  );

  Future<MovieDetails> getMovieDetail(int movieId);

  Future<CastResponse> getMovieCast(int movieId);

  Future<RelatedMovieResponseModel> getRelatedMovies(int movieId);

  Future<PopularMoviesResponseModel> searchMovies(String query, int page);
}
