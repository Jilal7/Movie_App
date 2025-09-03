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
      DateTime now = DateTime.now();

      DateTime firstDayLastMonth = DateTime(
        now.year,
        now.month - DimensionsResources.INT_1,
        DimensionsResources.INT_1,
      );
      DateTime lastDayLastMonth = DateTime(
        now.year,
        now.month,
        DimensionsResources.INT_1,
      );

      DateTime sixMonthsAgo = DateTime(
        now.year,
        now.month - DimensionsResources.INT_6,
        now.day,
      );

      String formatDate(DateTime date) =>
          "${date.year}-${date.month.toString().padLeft(DimensionsResources.INT_2, '0')}-${date.day.toString().padLeft(DimensionsResources.INT_2, '0')}";

      final lastMonthResponse = await dataManager.getLastMonthMovies(
        formatDate(firstDayLastMonth),
        formatDate(lastDayLastMonth),
      );

      final lastSixMonthResponse = await dataManager.getLastSixMonthMovies(
        formatDate(sixMonthsAgo),
        formatDate(now),
      );

      emit(
        HomeLoaded(
          todayTrending: response.results,
          popularMovies: papularResponse.results,
          lastMonthMovies: lastMonthResponse.results,
          last6MonthMovies: lastSixMonthResponse.results,
        ),
      );
    } catch (e) {
      emit(ErrorMessage(StringResources.STR_LOAD_MOVIE_ERROR));
    }
  }
}
