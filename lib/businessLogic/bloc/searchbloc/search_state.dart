import 'package:equatable/equatable.dart';

class SearchState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<dynamic> filteredMovies;

  SearchLoaded(this.filteredMovies);

  @override
  List<Object?> get props => [filteredMovies];
}
