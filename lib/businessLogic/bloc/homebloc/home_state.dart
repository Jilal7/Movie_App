part of 'home_bloc.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<MovieModel> popularMovies;
  final List<MovieModel> lastMonthMovies;
  final List<MovieModel> last6MonthMovies;

  HomeLoaded({
    required this.popularMovies,
    required this.lastMonthMovies,
    required this.last6MonthMovies,
  });
}

class ErrorMessage extends HomeState {
  final String message;

  ErrorMessage(this.message);
}
