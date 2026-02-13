import 'package:supabase_demo/login/core/supabaseclient.dart';

class AuthService {
  final _client = SupabaseConfig.client;

  Future<void> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signUp(password: password,email: email);

    final user = response.user;

    if(user == null) throw Exception('SignUp Faild');

    await _client.from('profiles').insert({
      'id':user.id,
      'username':username,
      'email':email
    });
  }
  

  Future<void> login(String email, String password) async {
    await _client.auth.signInWithPassword(password: password,email: email);
  }
  
}