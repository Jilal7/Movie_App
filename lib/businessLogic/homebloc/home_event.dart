part of 'home_bloc.dart';


abstract class HomeEvent extends Equatable{
  @override
  List<Object> get props => [];
}
class LoadMoviesEvent extends HomeEvent{
  final String category;
  LoadMoviesEvent(this.category);
  @override
  List<Object> get props => [category];
}
