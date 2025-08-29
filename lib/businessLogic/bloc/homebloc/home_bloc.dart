import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import '../../../dataProvider/model/movie_model.dart';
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
      final response = await dataManager.getMovies(DimensionsResources.INT_1);
      final papularResponse = await dataManager.getPopularMovies(
        DimensionsResources.INT_1,
      );

      emit(
        HomeLoaded(
          todayTrending: response.results,
          popularMovies: papularResponse.results,
          lastMonthMovies: papularResponse.results,
          last6MonthMovies: papularResponse.results,
        ),
      );
    } catch (e) {
      emit(ErrorMessage(StringResources.STR_LOAD_MOVIE_ERROR));
    }
  }
}
