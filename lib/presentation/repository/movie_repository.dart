import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:task11/dataProvider/model/movie_model.dart';

import '../../helper/dummy/dummy_data.dart';

class MovieRepository {
  Future<List<MovieModel>> fetchMoviesByCategory(String category) async {
    // final String response = await rootBundle.loadString(
    //     'assets/data/movies_dummy.json');
    // final Map<String, dynamic> jsonData = json.decode(response);

    final List<dynamic> moviesJson = dummyMoviesJson[category] ?? [];

    return moviesJson
        .map((json) => MovieModel.fromJson(json, category))
        .toList();
  }
}
