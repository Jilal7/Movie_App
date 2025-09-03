import 'package:json_annotation/json_annotation.dart';

part 'cast_model.g.dart';

@JsonSerializable()
class CastModel {
  final bool adult;
  final int gender;
  final int id;

  @JsonKey(name: "known_for_department")
  final String knownForDepartment;

  final String name;

  @JsonKey(name: "original_name")
  final String originalName;

  final double popularity;

  @JsonKey(name: "profile_path")
  final String? profilePath;

  @JsonKey(name: "cast_id")
  final int? castId;

  final String character;

  @JsonKey(name: "credit_id")
  final String creditId;

  final int order;

  CastModel({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    this.profilePath,
    this.castId,
    required this.character,
    required this.creditId,
    required this.order,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) =>
      _$CastModelFromJson(json);

  Map<String, dynamic> toJson() => _$CastModelToJson(this);
}
