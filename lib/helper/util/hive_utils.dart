import 'package:hive_flutter/hive_flutter.dart';

import '../../dataProvider/model/movie_detail_model.dart';

class HiveUtils {
  static const String favoritesBox = "favorites";

  static Future<void> initHive() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(MovieDetailModelAdapter().typeId)) {
      Hive.registerAdapter(MovieDetailModelAdapter());
    }

    await Hive.openBox<MovieDetailModel>(favoritesBox);
  }

  static Box<MovieDetailModel> getFavoritesBox() {
    return Hive.box<MovieDetailModel>(favoritesBox);
  }
}
