import 'package:bloc/bloc.dart';
import '../../../helper/constant/constants_resource.dart';
import '../../../repository/favourite_repository.dart';
import 'favorite_event.dart';
import 'favorite_state.dart';
import '../../../dataProvider/model/movie_detail_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FavoriteRepository repository;

  FavoriteBloc({required this.repository}) : super(FavoriteInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoading());
    try {
      final connectivity = await Connectivity().checkConnectivity();
      List<MovieDetailModel> favorites;

      if (connectivity.any((c) => c != ConnectivityResult.none)) {
        favorites = await repository.getFirebaseFavorites();
      } else {
        favorites = repository.getLocalFavorites();
      }

      emit(FavoriteLoaded(favorites));
    } catch (e) {
      emit(FavoriteError(ConstantResources.MOVIE_FAVOURITE_ERROR));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      final currentState = state;

      if (currentState is FavoriteLoaded) {
        final favorites = List<MovieDetailModel>.from(currentState.favorites);

        final isFav = favorites.any((m) => m.id == event.movie.id);
        if (isFav) {
          favorites.removeWhere((m) => m.id == event.movie.id);
        } else {
          favorites.add(event.movie);
        }

        emit(FavoriteLoaded(favorites));
      }
      await repository.toggleFavorite(event.movie);
    } catch (e) {
      emit(FavoriteError(ConstantResources.MOVIE_ADD_FAVOURITE_ERROR));
    }
  }
}
