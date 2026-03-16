// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trace_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TraceRecordAdapter extends TypeAdapter<TraceRecord> {
  @override
  final int typeId = 1;

  @override
  TraceRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TraceRecord(
      id: fields[0] as String,
      startTime: fields[1] as DateTime,
      endTime: fields[2] as DateTime?,
      points: (fields[3] as List).cast<TracePoint>(),
      distance: fields[4] as double,
      note: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TraceRecord obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.startTime)
      ..writeByte(2)
      ..write(obj.endTime)
      ..writeByte(3)
      ..write(obj.points)
      ..writeByte(4)
      ..write(obj.distance)
      ..writeByte(5)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TraceRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
