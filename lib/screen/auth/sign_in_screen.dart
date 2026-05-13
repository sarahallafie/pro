import 'package:flutter/material.dart';
import 'package:my_project1/constants/app_constants.dart';
import 'package:my_project1/main_screen.dart';
import 'package:my_project1/providers/auth_provider.dart';
import 'package:my_project1/screen/auth/sign_up_screen.dart';
import 'package:my_project1/widgets/auth_widgets.dart';
import 'package:provider/provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formkey = GlobalKey<FormState>();
  final _emailcontoller = TextEditingController();
  final _passwordcontollor = TextEditingController();

  @override
  void dispose() {
    _emailcontoller.dispose();
    _passwordcontollor.dispose();
    super.dispose();
  }

  Future<void> _signin() async {
    if (_formkey.currentState?.validate() ?? false) {
      final success =
          await Provider.of<AuthProvider>(context, listen: false).Signin(
        _emailcontoller.text,
        _passwordcontollor.text,
      );
      if (success && mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
          (Route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Text(
                  'Welcome Back !',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight(900)),
                ),
                SizedBox(height: 8),
                Text(
                  'Sign in to continue shopping',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight(500),
                  ),
                ),
                SizedBox(height: 40),
                Form(
                  key: _formkey,
                  child: Column(
                    children: [
                      AuthTextField(
                        label: 'Email',
                        hint: 'Enter your Email',
                        controller: _emailcontoller,
                        keyboardtype: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Plase enter your email";
                          }
                          if (!value.contains('@')) {
                            return "Pleasw enter a valid email";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      AuthTextField(
                        label: 'Password',
                        hint: 'Enter your Password',
                        controller: _passwordcontollor,
                        ispassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Plase enter your Password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Forgot Password ? ',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Consumer<AuthProvider>(
                        builder: (context, auth, child) {
                          if (auth.errormessage != null) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Text(
                                auth.errormessage!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                      Consumer<AuthProvider>(
                        builder: (context, auth, child) => AuthButton(
                          text: 'Sign In',
                          onPressed: _signin,
                          isLoading: auth.isLoading,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const AuthDivider(),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: SocailAuthButton(
                        text: 'Google',
                        icon: 'assets/icons/google.png',
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SocailAuthButton(
                        text: 'Facebook',
                        icon: 'assets/icons/facebook.png',
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Do Not have account',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>const SignUpScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: AppConstants.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
