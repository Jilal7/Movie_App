import 'package:json_annotation/json_annotation.dart';
import 'cast_model.dart';

part 'cast_response_model.g.dart';

@JsonSerializable()
class CastResponse {
  final int id;
  final List<CastModel> cast;

  CastResponse({required this.id, required this.cast});

  factory CastResponse.fromJson(Map<String, dynamic> json) =>
      _$CastResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CastResponseToJson(this);
}
