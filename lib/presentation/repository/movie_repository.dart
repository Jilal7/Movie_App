import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:task11/dataProvider/model/movie_model.dart';

import '../../helper/dummy/dummy_data.dart';

class MovieRepository {
  Future<List<MovieModel>> fetchMoviesByCategory(String category) async {
    final List<dynamic> moviesJson = dummyMoviesJson[category] ?? [];

    return moviesJson
        .map((json) => MovieModel.fromJason(json, category))
        .toList();
  }
}