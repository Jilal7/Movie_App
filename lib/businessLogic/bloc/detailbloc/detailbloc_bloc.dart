import 'package:bloc/bloc.dart';

import '../../../repository/data_manager_imp.dart';
import 'detailbloc_event.dart';
import 'detailbloc_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final DataManagerImp dataManager;

  DetailBloc({required this.dataManager}) : super(DetailInitial()) {
    on<FetchMovieDetail>(_onFetchMovieDetail);
    on<FetchRelatedMovies>(_onFetchRelatedMovies);
  }

  Future<void> _onFetchMovieDetail(
    FetchMovieDetail event,
    Emitter<DetailState> emit,
  ) async {
    emit(DetailLoading());
    try {
      final movie = await dataManager.getMovieDetail(event.movieId);
      final castResponse = await dataManager.getMovieCast(event.movieId);
      emit(DetailLoaded(movie: movie, cast: castResponse.cast));
      add(FetchRelatedMovies());
    } catch (e) {
      emit(DetailError(e.toString()));
    }
  }

  Future<void> _onFetchRelatedMovies(
    FetchRelatedMovies event,
    Emitter<DetailState> emit,
  ) async {
    try {
      final currentState = state; // <-- pehle state store karo
      if (currentState is DetailLoaded) {
        emit(RelatedMoviesLoading());
        final response = await dataManager.getRelatedMovies();
        emit(
          DetailLoaded(
            movie: currentState.movie,
            cast: currentState.cast,
            relatedMovies: response.results,
          ),
        );
      }
    } catch (e) {
      emit(RelatedMoviesError(e.toString()));
    }
  }
}
