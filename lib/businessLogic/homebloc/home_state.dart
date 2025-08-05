part of 'home_bloc.dart';

abstract class HomeState extends Equatable{}

class HomeInitial extends HomeState {
  @override
  List<Object?> get props => [];
}
class HomeLoading extends HomeState {
  @override
  List<Object?> get props => [];
}
class HomeLoaded extends HomeState {
  final List<MovieModel> movies;
  HomeLoaded(this.movies);
  @override
  List<Object?> get props => [movies];
}
class ErrorMessage extends HomeState {
  final String message;
  ErrorMessage(this.message);
  @override
  List<Object?> get props => [message];
}

