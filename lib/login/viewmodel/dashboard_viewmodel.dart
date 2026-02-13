import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_demo/login/models/imagemodel.dart';
import 'package:supabase_demo/login/services/location_service.dart';
import 'package:supabase_demo/login/services/storage_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardViewmodel extends ChangeNotifier {
  final _client = Supabase.instance.client;

  final _picker = ImagePicker();
  final _storageService = StorageService();
  final _locationService = LocationService();

  List<UserImageModel> images = [];
  String username = '';
  bool isLoading = false;

  Future<void> loadDashboard() async {
    isLoading = true;
    notifyListeners();

    final userId = _client.auth.currentUser!.id;

    ///fetch User name

    final profile = await _client
        .from('profiles')
        .select(username)
        .eq('id', userId)
        .single();

    username = profile['username'];

    final data = await _client
        .from('user_images')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    images = (data as List).map((e)=> UserImageModel.fromJson(e)).toList();
  }

  Future<void> takeandSaveImage() async {
    final picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked == null) return;

    final position = await _locationService.getLocation();
    final imageUrl = await _storageService.uploadImage(File(picked.path));

    await _storageService.saveImageData(
      imageUrl: imageUrl,
      latitude: position.latitude,
      longitude: position.longitude,
    );

    await loadDashboard();
  }
}
