import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();
}

class SearchMovies extends SearchEvent {
  final String query;

  const SearchMovies(this.query);

  @override
  List<Object?> get props => [query];
}

class ClearSearch extends SearchEvent {
  @override
  List<Object?> get props => [];
}
