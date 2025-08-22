import 'package:bloc/bloc.dart';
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

      if (connectivity != ConnectivityResult.none) {
        // internet available → get from Firestore
        favorites = await repository.getFirebaseFavorites();
        // sync to local Hive
        repository.saveLocalFavorites(favorites);
      } else {
        // offline → get from Hive
        favorites = repository.getLocalFavorites();
      }

      emit(FavoriteLoaded(favorites));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      await repository.toggleFavorite(event.movie);
      add(LoadFavorites());
    } catch (e) {
      emit(FavoriteError("Failed to toggle favorite: $e"));
    }
  }
}
