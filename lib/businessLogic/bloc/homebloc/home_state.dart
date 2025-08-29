part of 'home_bloc.dart';

class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<MovieModel> todayTrending;
  final List<MovieModel> popularMovies;
  final List<MovieModel> lastMonthMovies;
  final List<MovieModel> last6MonthMovies;

  const HomeLoaded({
    required this.todayTrending,
    required this.popularMovies,
    required this.lastMonthMovies,
    required this.last6MonthMovies,
  });

  @override
  List<Object?> get props => [
    todayTrending,
    popularMovies,
    lastMonthMovies,
    last6MonthMovies,
  ];
}

class ErrorMessage extends HomeState {
  final String message;

  const ErrorMessage(this.message);

  @override
  List<Object?> get props => [message];
}
