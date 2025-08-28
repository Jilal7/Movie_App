import 'package:json_annotation/json_annotation.dart';

part 'cast_model.g.dart';

@JsonSerializable()
class CastModel {
  final String name;
  final String character;
  final String role;

  @JsonKey(name: "profile_url", defaultValue: "")
  final String profileUrl;

  CastModel({
    required this.name,
    required this.character,
    required this.role,
    required this.profileUrl,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) =>
      _$CastModelFromJson(json);

  Map<String, dynamic> toJson() => _$CastModelToJson(this);
}
