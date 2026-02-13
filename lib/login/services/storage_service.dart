import 'dart:io';
import 'package:supabase_demo/login/core/supabaseclient.dart';

class StorageService {
  final _client = SupabaseConfig.client;

  Future<String> uploadImage(File file) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception("User not logged in");
    }

    final userId = user.id;
    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}.jpg';
    final filePath = '$userId/$fileName';

    await _client.storage
        .from('loginImages')   // Correct bucket name
        .upload(filePath, file);

    final imageUrl = _client.storage
        .from('loginImages')
        .getPublicUrl(filePath);

    return imageUrl;
  }

  Future<void> saveImageData({
    required String imageUrl,
    required double latitude,
    required double longitude,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception("User not logged in");
    }

    await _client.from('user_images').insert({
      'user_id': user.id,
      'image_url': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
    });
  }
}
