import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../dataProvider/model/movie_model.dart';
import '../../../helper/constant/constants_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../../repository/data_manager.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DataManager dataManager;

  HomeBloc({required this.dataManager}) : super(HomeInitial()) {
    on<LoadAllMoviesEvent>(_loadAllMovies);
  }

  Future<void> _loadAllMovies(
    LoadAllMoviesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final popular = await dataManager.getMoviesByCategory(
        ConstantResources.PAPULAR_LIST,
      );
      final lastMonth = await dataManager.getMoviesByCategory(
        ConstantResources.LAST_MONTH_LIST,
      );
      final last6Month = await dataManager.getMoviesByCategory(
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
