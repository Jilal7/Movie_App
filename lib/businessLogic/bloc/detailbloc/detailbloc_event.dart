import 'package:equatable/equatable.dart';
import 'package:task11/dataProvider/model/movie_detail_model.dart';

abstract class DetailEvent extends Equatable {
  const DetailEvent();

  @override
  List<Object?> get props => [];
}

class FetchMovieDetail extends DetailEvent {
  final int movieId;

  const FetchMovieDetail(this.movieId);

  @override
  List<Object?> get props => [movieId];
}

class FetchRelatedMovies extends DetailEvent {
  final int movieId;

  const FetchRelatedMovies(this.movieId);

  @override
  List<Object?> get props => [movieId];
}

class ShowLoader extends DetailEvent {
  final int movieId;

  const ShowLoader(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
