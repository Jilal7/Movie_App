import 'package:bloc/bloc.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';

import '../../../repository/data_manager_imp.dart';
import 'detailbloc_event.dart';
import 'detailbloc_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final DataManagerImp dataManager;

  DetailBloc({required this.dataManager}) : super(DetailInitial()) {
    on<FetchMovieDetail>(_onFetchMovieDetail);
    on<FetchRelatedMovies>(_onFetchRelatedMovies);
    on<ShowLoader>(_onShowLoader);
  }

  Future<void> _onShowLoader(
    ShowLoader event,
    Emitter<DetailState> emit,
  ) async {
    emit(DetailLoading());
    await Future.delayed(Duration(seconds: DimensionsResources.INT_2));
    add(FetchMovieDetail(event.movieId));
  }

  Future<void> _onFetchMovieDetail(
    FetchMovieDetail event,
    Emitter<DetailState> emit,
  ) async {
    try {
      final movie = await dataManager.getMovieDetail(event.movieId);
      final castResponse = await dataManager.getMovieCast(event.movieId);
      emit(
        DetailLoaded(
          movie: movie,
          cast: castResponse.cast,
          crew: castResponse.crew,
        ),
      );
      add(FetchRelatedMovies(event.movieId));
    } catch (e) {
      emit(DetailError(ConstantResources.MOVIE_DETAILED_ERROR));
    }
  }

  Future<void> _onFetchRelatedMovies(
    FetchRelatedMovies event,
    Emitter<DetailState> emit,
  ) async {
    try {
      final currentState = state;
      if (currentState is DetailLoaded) {
        emit(RelatedMoviesLoading());
        final response = await dataManager.getRelatedMovies(event.movieId);
        emit(
          DetailLoaded(
            movie: currentState.movie,
            cast: currentState.cast,
            crew: currentState.crew,
            relatedMovies: response.results,
          ),
        );
      }
    } catch (e) {
      emit(RelatedMoviesError(ConstantResources.MOVIE_RELATED_MOVIE_ERROR));
    }
  }
}
