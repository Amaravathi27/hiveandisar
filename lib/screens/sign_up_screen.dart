import 'package:flutter/material.dart';
import 'package:supabase_demo/screens/dashboard_screen.dart';
import 'package:supabase_demo/screens/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final supaBase = Supabase.instance.client;

  final _formKey = GlobalKey<FormState>();
  final _emailctrl = TextEditingController();
  final _passwordctrl = TextEditingController();
  final _confirmPassorctrl = TextEditingController();

  bool _isLoading = false;
  bool _obsecurePassword = true;
  bool _obsecureConfirmPassword = true;

  void dispose() {
    _passwordctrl.dispose();
    _emailctrl.dispose();
    _confirmPassorctrl.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;

    if (_passwordctrl.text != _confirmPassorctrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Password Does Not Match'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await supaBase.auth.signUp(
        password: _passwordctrl.text,
        email: _emailctrl.text.trim(),
      );

      if (mounted) {
        if (response.session != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DashboardScreen()),
          );
        } 
        else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Check Your Email to Confirm the Account'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop();
        }
      }
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.primary
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person,size: 40,),
                  ),
                  SizedBox(height: 35),
                  Text(
                    'Create a New Account',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Sing Up to create an new Account',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                   SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10),),
                    padding: EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _emailctrl,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              hintText: 'Enter Your Email',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please Enter a Email Text';
                              }
                              if (!value.contains('@')) {
                                return 'Pleae Enter a Valid Email Id';
                              }
                              
                            },
                          ),
                            SizedBox(height: 20,),
                          TextFormField(
                            controller: _passwordctrl,
                            obscureText: _obsecurePassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              hintText: "Enter Your Password",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _obsecurePassword = !_obsecurePassword;
                                  });
                                },
                                icon: Icon(
                                  _obsecurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please Enter the Valid Password';
                              }
                              
                            },
                          ),
                          SizedBox(height: 20,),
                          TextFormField(
                            controller: _confirmPassorctrl,
                            obscureText: _obsecureConfirmPassword,
                            decoration: InputDecoration(
                              labelText: 'Confirm Password',
                              hintText: "Enter Your Confirm Password",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _obsecureConfirmPassword =
                                        !_obsecureConfirmPassword;
                                  });
                                },
                                icon: Icon(
                                  _obsecureConfirmPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Re - enter the correct password';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              
                              onPressed: _isLoading ? null : _signUp,
                              child: _isLoading
                                  ? SizedBox(
                                      height: 40,
                                      width: 40,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      'Sign In',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      'Already Have an Account Click Here to Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
