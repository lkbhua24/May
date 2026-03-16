import 'package:hive/hive.dart';
import 'trace_point.dart';

part 'trace_record.g.dart';

@HiveType(typeId: 1)
class TraceRecord extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime startTime;

  @HiveField(2)
  DateTime? endTime;

  @HiveField(3)
  List<TracePoint> points;

  @HiveField(4)
  double distance; // meters

  @HiveField(5)
  String note;

  TraceRecord({
    required this.id,
    required this.startTime,
    this.endTime,
    this.points = const [],
    this.distance = 0.0,
    this.note = '',
  });
}
