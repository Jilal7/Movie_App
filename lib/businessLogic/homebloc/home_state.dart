part of 'home_bloc.dart';

abstract class HomeState extends Equatable {}

class HomeInitial extends HomeState {
  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState {
  @override
  List<Object?> get props => [];
}

class HomeLoaded extends HomeState {
  final List<MovieModel> popularMovies;
  final List<MovieModel> lastMonthMovies;
  final List<MovieModel> last6MonthMovies;

  HomeLoaded({
    required this.popularMovies,
    required this.lastMonthMovies,
    required this.last6MonthMovies,
  });

  @override
  List<Object?> get props =>
      [
        popularMovies,
        lastMonthMovies,
        last6MonthMovies,
      ];
}

class ErrorMessage extends HomeState {
  final String message;

  ErrorMessage(this.message);

  @override
  List<Object?> get props => [message];
}
