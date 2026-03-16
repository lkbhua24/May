// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StoreRecordAdapter extends TypeAdapter<StoreRecord> {
  @override
  final int typeId = 0;

  @override
  StoreRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StoreRecord(
      id: fields[0] as String,
      name: fields[1] as String,
      address: fields[2] as String,
      latitude: fields[3] as double?,
      longitude: fields[4] as double?,
      rating: fields[5] as double,
      tags: (fields[6] as List).cast<String>(),
      cost: fields[7] as double?,
      images: (fields[8] as List).cast<String>(),
      note: fields[9] as String,
      createdAt: fields[10] as DateTime,
      updatedAt: fields[11] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, StoreRecord obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.address)
      ..writeByte(3)
      ..write(obj.latitude)
      ..writeByte(4)
      ..write(obj.longitude)
      ..writeByte(5)
      ..write(obj.rating)
      ..writeByte(6)
      ..write(obj.tags)
      ..writeByte(7)
      ..write(obj.cost)
      ..writeByte(8)
      ..write(obj.images)
      ..writeByte(9)
      ..write(obj.note)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StoreRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
