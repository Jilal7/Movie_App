import 'package:equatable/equatable.dart';

class GenreState extends Equatable {
  final Map<String, bool> genres;
  final String selectedSort;

  const GenreState({required this.genres, required this.selectedSort});

  @override
  List<Object?> get props => [genres, selectedSort];

  GenreState copyWith({Map<String, bool>? genres, String? selectedSort}) {
    return GenreState(
      genres: genres ?? this.genres,
      selectedSort: selectedSort ?? this.selectedSort,
    );
  }
}
