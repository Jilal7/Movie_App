// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cast_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CastModel _$CastModelFromJson(Map<String, dynamic> json) => CastModel(
      name: json['name'] as String,
      character: json['character'] as String,
      role: json['role'] as String,
      profileUrl: json['profile_url'] as String? ?? '',
    );

Map<String, dynamic> _$CastModelToJson(CastModel instance) => <String, dynamic>{
      'name': instance.name,
      'character': instance.character,
      'role': instance.role,
      'profile_url': instance.profileUrl,
    };
