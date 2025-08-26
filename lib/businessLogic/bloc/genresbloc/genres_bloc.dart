// genres_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'genres_event.dart';
import 'genres_state.dart';

class GenreBloc extends Bloc<GenreEvent, GenreState> {
  GenreBloc()
    : super(
        GenreState(
          genres: {
            "All": false,
            "Horror": false,
            "Action": false,
            "Thriller": false,
            "Drama": false,
            "Comedy": false,
            "Fantasy": false,
            "Sci-fi": false,
            "History": false,
            "Anime": false,
            "Romantic": false,
            "Crime": false,
          },
          sortBy: null, // No default sort
        ),
      ) {
    // Toggle genre logic
    on<ToggleGenre>((event, emit) {
      final current = Map<String, bool>.from(state.genres);

      if (event.genreName == "All") {
        current.updateAll((key, value) => key == "All");
      } else {
        current["All"] = false;
        current[event.genreName] = !(current[event.genreName] ?? false);
      }

      emit(state.copyWith(genres: current));
    });

    on<ChangeSort>((event, emit) {
      emit(state.copyWith(sortBy: event.sortBy));
    });
  }
}
