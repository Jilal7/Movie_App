import 'package:task11/dataProvider/model/movie_detail_model.dart';

import '../dataProvider/model/movies_response_model.dart';

abstract class DataManagerImp {
  Future<MoviesResponseModel> getMovies();

  Future<MovieDetailModel> getMovieDetail(int movieId);
}
