import 'cast_model.dart';

class CastResponse {
  final int id;
  final List<CastModel> cast;

  CastResponse({required this.id, required this.cast});

  factory CastResponse.fromJson(Map<String, dynamic> json) {
    return CastResponse(
      id: json['id'] ?? 0,
      cast:
          (json['cast'] as List<dynamic>)
              .map((e) => CastModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}
