import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_demo/services/auth_service.dart';
import 'package:supabase_demo/services/location_service.dart';
import 'package:supabase_demo/services/storage_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardViewmodel extends ChangeNotifier {
  final supaBase = Supabase.instance.client;
  final picker = ImagePicker();

  String userName = '';
  List<Map<String, dynamic>> records = [];

  Future<void> init() async {
    userName = await AuthService().getUserName();
    notifyListeners();
    await fetchRecords();
  }

  Future<void> takePhoto() async {
    final img = await picker.pickImage(source: ImageSource.camera);
    if (img == null) return;

    final imagePosition = await LocationService().getLocation();
    final imageUrl = await StorageService().upload(File(img.path));

    print('IMAGE URL => $imageUrl');

    await supaBase.from('lbimages').insert({
      'user_id': supaBase.auth.currentUser!.id,
      'image_url': imageUrl,
      'latitude': imagePosition.latitude,
      'longitude': imagePosition.longitude,
    });

    await fetchRecords();
  }

  Future<void> fetchRecords() async {
    final res = await supaBase
        .from('lbimages')
        .select()
        .eq('user_id', supaBase.auth.currentUser!.id)
        .order('created_at', ascending: true);

    records = List<Map<String, dynamic>>.from(res);

    print('RECORDS => $records');
    notifyListeners();
  }
}
