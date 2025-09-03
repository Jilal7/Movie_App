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

  @GET("discover/movie")
  Future<PopularMoviesResponseModel> getLastMonthMovies(
    @Query("primary_release_date.gte") String startDate,
    @Query("primary_release_date.lte") String endDate,
    @Query("sort_by") String sortBy,
  );

  @GET("discover/movie")
  Future<PopularMoviesResponseModel> getLastSixMonthMovies(
    @Query("primary_release_date.gte") String startDate,
    @Query("primary_release_date.lte") String endDate,
    @Query("sort_by") String sortBy,
  );

  @GET("movie/{id}")
  Future<MovieDetails> getMovieDetail(@Path("id") int movieId);

  @GET("movie/{id}/credits")
  Future<CastResponse> getMovieCast(@Path("id") int movieId);

  @GET("movie/{id}/recommendations")
  Future<RelatedMovieResponseModel> getRelatedMovies(@Path("id") int movieId);

  @GET("search/movie")
  Future<PopularMoviesResponseModel> searchMovies(
    @Query("query") String query,
    @Query("include_adult") bool includeAdult,
    @Query("language") String language,
    @Query("page") int page,
  );
}
