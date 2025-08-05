import 'package:flutter/foundation.dart';

class MovieModel{
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String category;

  MovieModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.category
});
  factory MovieModel.fromJason(Map<String,dynamic>json,String category){
    return MovieModel(
      id: json['id'],
      title: json['title']??'',
      overview: json['overview']??'',
      posterPath: json['posterPath']??'',
      backdropPath: json['backdropPath']??'',
      category: category,

    );

  }
}