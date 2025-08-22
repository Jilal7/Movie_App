import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/adapters.dart';
import '../../dataProvider/model/movie_detail_model.dart';
import '../helper/util/hive_utils.dart';

class FavoriteRepository {
  final _firebase = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  final _hiveBox = HiveUtils.getFavoritesBox();

  Future<void> toggleFavorite(MovieDetailModel movie) async {
    final userId = _auth.currentUser?.uid;
    final isFav = _hiveBox.containsKey(movie.id);

    if (isFav) {
      await _hiveBox.delete(movie.id);
      if (userId != null) {
        await _firebase
            .collection("Users")
            .doc(userId)
            .collection("favorites")
            .doc(movie.id.toString())
            .delete();
      }
    } else {
      await _hiveBox.put(movie.id, movie);
      if (userId != null) {
        await _firebase
            .collection("Users")
            .doc(userId)
            .collection("favorites")
            .doc(movie.id.toString())
            .set(movie.toJson());
      }
    }
  }

  Future<List<MovieDetailModel>> getFirebaseFavorites() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];
    final snapshot =
        await _firebase
            .collection("Users")
            .doc(userId)
            .collection("favorites")
            .get();
    return snapshot.docs
        .map((doc) => MovieDetailModel.fromJson(doc.data()))
        .toList();
  }

  List<MovieDetailModel> getLocalFavorites() {
    return _hiveBox.values.toList();
  }

  void saveLocalFavorites(List<MovieDetailModel> favorites) {
    _hiveBox.clear();
    for (var movie in favorites) {
      _hiveBox.put(movie.id, movie);
    }
  }
}
