import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {}

class SearchMovies extends SearchEvent {
  final String query;
  final List<dynamic> movies;

  SearchMovies(this.query, this.movies);

  @override
  List<Object?> get props => [query, movies];
}

class ClearSearch extends SearchEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
