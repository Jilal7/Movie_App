import 'package:task11/helper/enum/sort_movie.dart';

abstract class GenreEvent {}

class ToggleGenre extends GenreEvent {
  final String genreName;

  ToggleGenre(this.genreName);
}

class ChangeSort extends GenreEvent {
  final SortBy sortBy;

  ChangeSort(this.sortBy);
}
