import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/dataProvider/model/movie_model.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/repository/movie_repository.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieRepository movieRepository;

  HomeBloc({required this.movieRepository}) : super(HomeInitial()) {
    on<LoadAllMoviesEvent>(_loadAllMovies);
  }

  Future<void> _loadAllMovies(
    LoadAllMoviesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final popular = await movieRepository.fetchMoviesByCategory(
        ConstantResources.PAPULAR_LIST,
      );
      final lastMonth = await movieRepository.fetchMoviesByCategory(
        ConstantResources.LAST_MONTH_LIST,
      );
      final last6Month = await movieRepository.fetchMoviesByCategory(
        ConstantResources.LAST_SIX_MONTH_LIST,
      );

      emit(
        HomeLoaded(
          popularMovies: popular,
          lastMonthMovies: lastMonth,
          last6MonthMovies: last6Month,
        ),
      );
    } catch (e) {
      emit(ErrorMessage(StringResources.STR_LOAD_MOVIE_ERROR));
    }
  }
}
