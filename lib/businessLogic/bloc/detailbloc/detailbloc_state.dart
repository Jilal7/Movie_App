import 'package:equatable/equatable.dart';
import 'package:task11/dataProvider/model/movie_detail_model.dart';

abstract class DetailState extends Equatable {
  const DetailState();

  @override
  List<Object?> get props => [];
}

class DetailInitial extends DetailState {}

class DetailLoading extends DetailState {}

class DetailLoaded extends DetailState {
  final MovieDetailModel movie;

  const DetailLoaded({required this.movie});

  @override
  List<Object?> get props => [movie];
}

class DetailError extends DetailState {
  final String message;

  const DetailError(this.message);

  @override
  List<Object?> get props => [message];
}
