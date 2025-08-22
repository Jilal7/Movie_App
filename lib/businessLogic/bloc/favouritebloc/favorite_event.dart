import 'package:equatable/equatable.dart';
import '../../../dataProvider/model/movie_detail_model.dart';

abstract class FavoriteEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoriteEvent {} // screen open

class ToggleFavorite extends FavoriteEvent {
  final MovieDetailModel movie;

  ToggleFavorite(this.movie);

  @override
  List<Object?> get props => [movie];
}
