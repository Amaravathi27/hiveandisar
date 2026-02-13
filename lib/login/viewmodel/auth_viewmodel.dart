import 'package:flutter/foundation.dart';
import 'package:supabase_demo/login/services/auth_service.dart';

class AuthViewmodel extends ChangeNotifier {

  final _authService = AuthService();

  Future<void> signUp(
    String username,
    String email,
    String password
  ) async {
    await _authService.signUp(username: username, email: email, password: password);
  }

  Future<void> login(String email,String password) async {
    await _authService.login(email, password);
  }
  
}