import 'package:task11/helper/constant/constants_resource.dart';

import '../dataProvider/model/movie_model.dart';
import '../dataProvider/model/movies_response_model.dart';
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

  Future<List<MovieModel>> getMoviesByCategory(String category) async {
    final response = await getMovies();

    switch (category) {
      case ConstantResources.PAPULAR_LIST:
        return response.popular;
      case ConstantResources.LAST_MONTH_LIST:
        return response.lastMonth;
      case ConstantResources.LAST_SIX_MONTH_LIST:
        return response.last6Month;
      default:
        return [];
    }
  }
}
