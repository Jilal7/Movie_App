
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/dataProvider/model/movie_model.dart';
import 'package:task11/presentation/repository/movie_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieRepository movieRepository;
  HomeBloc({required this.movieRepository}) : super(HomeInitial()) {
    on<LoadMoviesEvent>(_loadMovies);
  }
  Future<void> _loadMovies(LoadMoviesEvent event,Emitter<HomeState>emit)async{
    emit(HomeLoading());
    try{
      final movies= await movieRepository.fetchMoviesByCategory(event.category);
      emit(HomeLoaded(movies));
    }
    catch(e){
      emit(ErrorMessage('failed to load movie'));
    }
  }
}
