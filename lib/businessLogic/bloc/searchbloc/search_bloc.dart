import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_event.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc() : super(SearchInitial()) {
    on<SearchMovies>(_onSearchMovies);
    on<ClearSearch>(_onClearSearch);
  }

  void _onSearchMovies(SearchMovies event, Emitter<SearchState> emit) {
    if (event.query.isEmpty) {
      emit(SearchLoaded([]));
      return;
    }

    final search = event.query.toLowerCase();
    final filtered =
        event.movies.where((movie) {
          final title = movie.title.toString().toLowerCase();
          final overview = movie.overview.toString().toLowerCase();
          final genres = movie.genres.map((g) => g.toLowerCase()).join(" ");
          return title.contains(search) ||
              overview.contains(search) ||
              genres.contains(search);
        }).toList();

    emit(SearchLoaded(filtered));
  }

  void _onClearSearch(ClearSearch event, Emitter<SearchState> emit) {
    emit(SearchLoaded([]));
  }
}
