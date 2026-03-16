import 'package:hive/hive.dart';

part 'trace_point.g.dart';

@HiveType(typeId: 2)
class TracePoint {
  @HiveField(0)
  final double latitude;

  @HiveField(1)
  final double longitude;

  @HiveField(2)
  final DateTime timestamp;

  @HiveField(3)
  final double accuracy;

  TracePoint({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.accuracy = 0.0,
  });
}
