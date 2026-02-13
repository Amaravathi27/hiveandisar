import 'package:hive_flutter/adapters.dart';

part 'hive_model.g.dart';

@HiveType(typeId: 0)
class ImageModel extends HiveObject {

  @HiveField(0)
  String imagePath;

  @HiveField(1)
  double latitude;

  @HiveField(2)
  double longitude;

  @HiveField(4)
  DateTime createAt;

  ImageModel({
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.createAt,
  });
}