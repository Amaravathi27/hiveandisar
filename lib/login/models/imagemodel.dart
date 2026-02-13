class UserImageModel {
  final String username;
  final String imageUrl;
  final double latitude;
  final double longitude;

  UserImageModel({
    required this.username,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
  });

  factory UserImageModel.fromJson(Map<String, dynamic> json) {
    return UserImageModel(
      username: json['username'],
      imageUrl: json['image_url'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
