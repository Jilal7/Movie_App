import 'package:equatable/equatable.dart';
import 'package:task11/helper/enum/sort_movie.dart';

abstract class GenreEvent extends Equatable {}

class ToggleGenreEvent extends GenreEvent {
  final String genreName;

  ToggleGenreEvent(this.genreName);

  @override
  List<Object?> get props => [genreName];
}

class ChangeSortEvent extends GenreEvent {
  final String sort;

  ChangeSortEvent(this.sort);

  @override
  List<Object?> get props => [sort];
}
