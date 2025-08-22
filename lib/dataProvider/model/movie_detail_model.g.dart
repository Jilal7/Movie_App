// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_detail_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovieDetailModelAdapter extends TypeAdapter<MovieDetailModel> {
  @override
  final int typeId = 0;

  @override
  MovieDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovieDetailModel(
      id: fields[0] as int,
      title: fields[1] as String,
      tagline: fields[2] as String,
      releaseDate: fields[3] as String,
      runtime: fields[4] as int,
      rating: fields[5] as double,
      synopsis: fields[6] as String,
      posterUrl: fields[7] as String,
      backdropUrl: fields[8] as String,
      trailerUrl: fields[10] as String?,
      genres: (fields[9] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, MovieDetailModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.tagline)
      ..writeByte(3)
      ..write(obj.releaseDate)
      ..writeByte(4)
      ..write(obj.runtime)
      ..writeByte(5)
      ..write(obj.rating)
      ..writeByte(6)
      ..write(obj.synopsis)
      ..writeByte(7)
      ..write(obj.posterUrl)
      ..writeByte(8)
      ..write(obj.backdropUrl)
      ..writeByte(9)
      ..write(obj.genres)
      ..writeByte(10)
      ..write(obj.trailerUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
