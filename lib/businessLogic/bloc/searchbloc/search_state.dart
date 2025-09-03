import 'package:equatable/equatable.dart';
import 'package:task11/dataProvider/model/movie_model.dart';

class SearchState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<MovieModel> movies;

  SearchLoaded(this.movies);

  @override
  List<Object?> get props => [movies];
}
