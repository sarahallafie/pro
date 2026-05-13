import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userEmailKet = 'user_Email';
  static const String _userNameKey = 'user_name';
  static const String _passwordKey = 'user_password';

  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _userEmail;
  String? _userName;
  String? _errormessage;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get errormessage => _errormessage;

  Future<void> initializeAuth() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
    if (_isLoggedIn) {
      _userEmail = prefs.getString(_userEmailKet);
      _userName = prefs.getString(_userNameKey);
    }

    notifyListeners();
  }
//   Future<bool> Signin(String email, String password)async{
//     try{
// _isLoading=true;
// _errormessage=null;

//     notifyListeners();
// await Future.delayed(const Duration(seconds: 1));
// if(password.length < 6){
//   throw Exception("Password must be at least 6 characters");

// }
// final prefs = await SharedPreferences.getInstance();
// await prefs.setBool(_isLoggedInKey, true);
// await prefs.setString(_userEmailKet, email);
// await prefs.setString(_userNameKey, email.split('@')[0]);

// _isLoggedIn=true;
// _userEmail=email;
// _userName=email.split('@')[0];
// _isLoading = false;

//     } catch(e){
//       _isLoading =false;
//       _errormessage=e.toString();
//        notifyListeners();
//        return false;

//     }
//   }
// }
Future<bool> Signin(String email, String password) async {
  try {
    _isLoading = true;
    _errormessage = null;

    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (password.length < 6) {
      throw Exception("Password must be at least 6 characters");
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(_isLoggedInKey, true);
    await prefs.setString(_userEmailKet, email);
    await prefs.setString(_userNameKey, email.split('@')[0]);

    _isLoggedIn = true;
    _userEmail = email;
    _userName = email.split('@')[0];
    _isLoading = false;

    notifyListeners();

    return true;

  } catch (e) {
    _isLoading = false;
    _errormessage = e.toString();

    notifyListeners();

    return false;
  }
}}
