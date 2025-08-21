import 'package:task11/dataProvider/model/cast_response_model.dart';
import 'package:task11/dataProvider/model/movie_detail_model.dart';
import 'package:task11/dataProvider/model/related_movie_response_model.dart';

import '../dataProvider/model/cast_model.dart';
import '../dataProvider/model/movies_response_model.dart';

abstract class DataManagerImp {
  Future<MoviesResponseModel> getMovies();

  Future<MovieDetailModel> getMovieDetail(int movieId);

  Future<CastResponse> getMovieCast(int movieId);

  Future<RelatedMoviesResponseModel> getRelatedMovies();
}
