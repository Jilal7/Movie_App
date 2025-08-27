import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'genres_event.dart';
import 'genres_state.dart';

class GenreBloc extends Bloc<GenreEvent, GenreState> {
  GenreBloc()
    : super(
        GenreState(
          genres: {
            StringResources.STR_ALL: true,
            StringResources.STR_FANTASY: false,
            StringResources.STR_HORROR: false,
            StringResources.STR_SCIFI: false,
            StringResources.STR_ACTION: false,
            StringResources.STR_HISTORY: false,
            StringResources.STR_THRILLER: false,
            StringResources.STR_ANIME: false,
            StringResources.STR_DRAMA: false,
            StringResources.STR_ROMANTIC: false,
            StringResources.STR_COMEDY: false,
            StringResources.STR_CRIME: false,
          },
          selectedSort: StringResources.STR_MOST_POPULAR,
        ),
      ) {
    on<ToggleGenreEvent>((event, emit) {
      final updatedGenres = Map<String, bool>.from(state.genres);

      if (event.genreName == StringResources.STR_ALL) {
        updatedGenres.updateAll((key, value) => key == StringResources.STR_ALL);
      } else {
        updatedGenres[StringResources.STR_ALL] = false;
        updatedGenres[event.genreName] =
            !(updatedGenres[event.genreName] ?? false);
      }

      emit(state.copyWith(genres: updatedGenres));
    });

    on<ChangeSortEvent>((event, emit) {
      emit(state.copyWith(selectedSort: event.sort));
    });
  }
}
