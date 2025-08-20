import 'package:bloc/bloc.dart';

import '../../../repository/data_manager_imp.dart';
import 'detailbloc_event.dart';
import 'detailbloc_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final DataManagerImp dataManager;

  DetailBloc({required this.dataManager}) : super(DetailInitial()) {
    on<FetchMovieDetail>(_onFetchMovieDetail);
    // on<ToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onFetchMovieDetail(
    FetchMovieDetail event,
    Emitter<DetailState> emit,
  ) async {
    emit(DetailLoading());
    try {
      final movie = await dataManager.getMovieDetail(event.movieId);

      emit(DetailLoaded(movie: movie));
    } catch (e) {
      emit(DetailError(e.toString()));
    }
  }
}
