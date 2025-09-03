import 'package:equatable/equatable.dart';
import '../../../dataProvider/model/movie_detail_model.dart';

abstract class FavoriteEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoriteEvent {}

class ToggleFavorite extends FavoriteEvent {
  final MovieDetails movie;

  ToggleFavorite(this.movie);

  @override
  List<Object?> get props => [movie];
}
