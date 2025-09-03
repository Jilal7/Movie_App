import 'package:equatable/equatable.dart';
import 'package:task11/dataProvider/model/cast_model.dart';
import 'package:task11/dataProvider/model/cast_response_model.dart';
import 'package:task11/dataProvider/model/crew_model.dart';
import 'package:task11/dataProvider/model/movie_detail_model.dart';

import '../../../dataProvider/model/related_movie_model.dart';

class DetailState extends Equatable {
  const DetailState();

  @override
  List<Object?> get props => [];
}

class DetailInitial extends DetailState {}

class DetailLoading extends DetailState {}

class DetailLoaded extends DetailState {
  final MovieDetails movie;
  final List<CastModel> cast;
  final List<CrewModel> crew;
  final List<RelatedMovieModel> relatedMovies;

  const DetailLoaded({
    required this.movie,
    required this.cast,
    required this.crew,
    this.relatedMovies = const [],
  });

  @override
  List<Object?> get props => [movie, cast];
}

class DetailError extends DetailState {
  final String message;

  const DetailError(this.message);

  @override
  List<Object?> get props => [message];
}

class RelatedMoviesLoading extends DetailState {}

class RelatedMoviesError extends DetailState {
  final String message;

  const RelatedMoviesError(this.message);

  @override
  List<Object?> get props => [message];
}

class DetailTempLoading extends DetailState {}
