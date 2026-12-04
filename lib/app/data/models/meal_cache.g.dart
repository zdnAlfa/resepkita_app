// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_cache.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class MealCacheAdapter extends TypeAdapter<MealCache> {
  @override
  final typeId = 0;

  @override
  MealCache read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MealCache(
      id: fields[0] as String,
      title: fields[1] as String,
      category: fields[2] as String,
      area: fields[3] as String,
      imageUrl: fields[4] as String,
      instructions: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MealCache obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.area)
      ..writeByte(4)
      ..write(obj.imageUrl)
      ..writeByte(5)
      ..write(obj.instructions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MealCacheAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
