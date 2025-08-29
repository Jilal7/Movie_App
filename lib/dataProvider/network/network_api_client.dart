import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../model/movies_response_model.dart';
import '../model/movie_detail_model.dart';
import '../model/cast_response_model.dart';
import '../model/popular_movies_response_model.dart';
import '../model/related_movie_response_model.dart';

part 'network_api_client.g.dart';

@RestApi(baseUrl: "https://api.themoviedb.org/3/")
abstract class NetworkApiClient {
  factory NetworkApiClient(Dio dio, {String baseUrl}) = _NetworkApiClient;

  @GET("trending/movie/day")
  Future<MoviesResponseModel> getMovies(@Query("page") int page);

  @GET("movie/popular")
  Future<PopularMoviesResponseModel> getPopularMovies(@Query("page") int page);

  @GET("movie/{id}")
  Future<MovieDetailModel> getMovieDetail(@Path("id") int movieId);

  @GET("movie/{id}/credits")
  Future<CastResponse> getMovieCast(@Path("id") int movieId);

  @GET("movie/{id}/similar")
  Future<RelatedMovieResponseModel> getRelatedMovies(@Path("id") int movieId);
}
