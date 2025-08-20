import '../dataProvider/model/movies_response_model.dart';

abstract class DataManagerImp {
  Future<MoviesResponseModel> getMovies();
}
