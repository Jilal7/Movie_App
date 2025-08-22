class CastModel {
  final String name;
  final String character;
  final String role;
  final String profileUrl;

  CastModel({
    required this.name,
    required this.character,
    required this.role,
    required this.profileUrl,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    return CastModel(
      name: json['name'] ?? '',
      character: json['character'] ?? '',
      role: json['role'] ?? '',
      profileUrl: json['profile_url'] ?? '',
    );
  }
}
