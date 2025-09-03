import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_event.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_state.dart';

import '../../../repository/data_manager_imp.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final DataManagerImp dataManager;

  SearchBloc({required this.dataManager}) : super(SearchInitial()) {
    on<SearchMovies>(_onSearchMovies);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onSearchMovies(
    SearchMovies event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(SearchLoading());
    try {
      final response = await dataManager.searchMovies(event.query, 1);
      emit(SearchLoaded(response.results));
    } catch (e) {
      emit(SearchLoaded([]));
    }
  }

  void _onClearSearch(ClearSearch event, Emitter<SearchState> emit) {
    emit(SearchLoaded([]));
  }
}
