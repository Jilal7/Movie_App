import 'package:task11/dataProvider/model/cast_response_model.dart';
import '../dataProvider/model/movie_detail_model.dart';
import '../dataProvider/model/movies_response_model.dart';
import '../dataProvider/model/popular_movies_response_model.dart';
import '../dataProvider/model/related_movie_response_model.dart';

abstract class DataManagerImp {
  Future<MoviesResponseModel> getMovies(int page);

  Future<PopularMoviesResponseModel> getPopularMovies(int page);

  Future<MovieDetailModel> getMovieDetail(int movieId);

  Future<CastResponse> getMovieCast(int movieId);

  Future<RelatedMovieResponseModel> getRelatedMovies(int movieId);
}
