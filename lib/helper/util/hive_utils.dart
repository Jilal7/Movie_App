import 'package:hive_flutter/hive_flutter.dart';
import '../../dataProvider/model/movie_detail_model.dart';

class HiveUtils {
  static const String favoritesBox = "favorites";

  static Future<void> initHive() async {
    await Hive.initFlutter();
    
    if (!Hive.isAdapterRegistered(MovieDetailsAdapter().typeId)) {
      Hive.registerAdapter(MovieDetailsAdapter());
    }
    if (!Hive.isAdapterRegistered(GenreAdapter().typeId)) {
      Hive.registerAdapter(GenreAdapter());
    }
    if (!Hive.isAdapterRegistered(ProductionCompanyAdapter().typeId)) {
      Hive.registerAdapter(ProductionCompanyAdapter());
    }
    if (!Hive.isAdapterRegistered(ProductionCountryAdapter().typeId)) {
      Hive.registerAdapter(ProductionCountryAdapter());
    }
    if (!Hive.isAdapterRegistered(SpokenLanguageAdapter().typeId)) {
      Hive.registerAdapter(SpokenLanguageAdapter());
    }

    await Hive.openBox<MovieDetails>(favoritesBox);
  }

  static Box<MovieDetails> getFavoritesBox() {
    return Hive.box<MovieDetails>(favoritesBox);
  }
}
