import 'package:flutter/material.dart';
import 'package:supabase_demo/screens/login_screen.dart';
import 'package:supabase_demo/screens/sign_up_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthConnectionScreen extends StatefulWidget {
  const AuthConnectionScreen({super.key});

  @override
  State<AuthConnectionScreen> createState() => _AuthConnectionScreenState();
}

class _AuthConnectionScreenState extends State<AuthConnectionScreen> {

  final supaBase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuth();
    },);
    
  }

  Future<void> _checkAuth() async {

    final authSession = supaBase.auth.currentSession;

    if (mounted) {
      if (authSession != null) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignupScreen()));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
      }
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator(),),
    );
  }
}