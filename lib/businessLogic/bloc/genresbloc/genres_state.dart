import 'package:equatable/equatable.dart';
import 'package:task11/helper/enum/sort_movie.dart';

class GenreState extends Equatable {
  final Map<String, bool> genres;
  final SortBy? sortBy;

  const GenreState({required this.genres, required this.sortBy});

  GenreState copyWith({Map<String, bool>? genres, SortBy? sortBy}) {
    return GenreState(
      genres: genres ?? this.genres,
      sortBy: sortBy ?? this.sortBy,
    );
  }

  @override
  List<Object?> get props => [genres, sortBy];
}
