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
}
