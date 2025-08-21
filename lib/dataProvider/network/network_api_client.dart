import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../model/cast_model.dart';
import '../model/cast_response_model.dart';
import '../model/movie_detail_model.dart';
import '../model/movies_response_model.dart';
import '../model/related_movie_response_model.dart';

part 'network_api_client.g.dart';

@RestApi()
abstract class NetworkApiClient {
  factory NetworkApiClient(Dio dio, {String baseUrl}) = _NetworkApiClient;

  @GET("v1/movies/get-all")
  Future<MoviesResponseModel> getMovies();

  @GET("v1/movies/get-detail/{id}")
  Future<MovieDetailModel> getMovieDetail(@Path("id") int movieId);

  @GET("v1/movies/get-cast/{id}")
  Future<CastResponse> getMovieCast(@Path("id") int movieId);

  @GET("v1/movies/get-related")
  Future<RelatedMoviesResponseModel> getRelatedMovies();
}
