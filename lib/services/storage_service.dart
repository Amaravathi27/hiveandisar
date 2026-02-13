import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

class StorageService {
  final supabase = Supabase.instance.client;

  Future<String> upload(File file) async {
    final user = supabase.auth.currentUser!;
    final path = '${user.id}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    await supabase.storage.from('loginImages').upload(path, file);

   final publicUrl = supabase.storage
    .from('loginImages')
    .getPublicUrl(path);

return publicUrl;
  }
}
