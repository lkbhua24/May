// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trace_point.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TracePointAdapter extends TypeAdapter<TracePoint> {
  @override
  final int typeId = 2;

  @override
  TracePoint read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TracePoint(
      latitude: fields[0] as double,
      longitude: fields[1] as double,
      timestamp: fields[2] as DateTime,
      accuracy: fields[3] as double,
    );
  }

  @override
  void write(BinaryWriter writer, TracePoint obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.latitude)
      ..writeByte(1)
      ..write(obj.longitude)
      ..writeByte(2)
      ..write(obj.timestamp)
      ..writeByte(3)
      ..write(obj.accuracy);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TracePointAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
