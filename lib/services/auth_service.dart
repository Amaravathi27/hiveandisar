import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<void> signUp(String email, String password, String name) async {
    final res = await supabase.auth.signUp(
      email: email.trim(),
      password: password,
    );

    final user = res.user;
    if (user == null) return;

    await supabase.from('profiles').insert({
      'id': user.id,          
      'name': name.trim(),   
      'email': email.trim(),  
    });
  }

  Future<void> signIn(String email, String password) async {
    await supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<String> getUserName() async {
    final user = supabase.auth.currentUser!;
    final res = await supabase
        .from('profiles')
        .select('name')
        .eq('id', user.id)
        .single();
    return res['name'];
  }
}
