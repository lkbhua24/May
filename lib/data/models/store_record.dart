import 'package:hive/hive.dart';

part 'store_record.g.dart';

@HiveType(typeId: 0)
class StoreRecord extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String address;

  @HiveField(3)
  double? latitude;

  @HiveField(4)
  double? longitude;

  @HiveField(5)
  double rating;

  @HiveField(6)
  List<String> tags;

  @HiveField(7)
  double? cost;

  @HiveField(8)
  List<String> images;

  @HiveField(9)
  String note;

  @HiveField(10)
  final DateTime createdAt;

  @HiveField(11)
  DateTime updatedAt;

  StoreRecord({
    required this.id,
    required this.name,
    this.address = '',
    this.latitude,
    this.longitude,
    this.rating = 0.0,
    this.tags = const [],
    this.cost,
    this.images = const [],
    this.note = '',
    required this.createdAt,
    required this.updatedAt,
  });

  StoreRecord copyWith({
    String? name,
    String? address,
    double? latitude,
    double? longitude,
    double? rating,
    List<String>? tags,
    double? cost,
    List<String>? images,
    String? note,
    DateTime? updatedAt,
  }) {
    return StoreRecord(
      id: this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      rating: rating ?? this.rating,
      tags: tags ?? this.tags,
      cost: cost ?? this.cost,
      images: images ?? this.images,
      note: note ?? this.note,
      createdAt: this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}
