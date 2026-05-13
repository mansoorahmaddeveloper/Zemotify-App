import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  Map<String, dynamic>? _user;
  String? _token;

  /// GETTERS
  Map<String, dynamic>? get user => _user;
  String? get token => _token;

  bool get isLoggedIn => _user != null;

  /// LOGIN FUNCTION
  void login({
    required Map<String, dynamic> user,
    required String token,
  }) {
    _user = user;
    _token = token;
    notifyListeners();
  }

  /// LOGOUT FUNCTION
  void logout() {
    _user = null;
    _token = null;
    notifyListeners();
  }

  /// USER HELPERS
  String get userName {
    if (_user == null) return "User";
    return "${_user!["first_name"] ?? ""} ${_user!["last_name"] ?? ""}".trim();
  }

  String get email {
    return _user?["email"] ?? "";
  }

  String get firstLetter {
    if (_user == null) return "U";
    String name = _user!["first_name"] ?? "";
    return name.isNotEmpty ? name[0].toUpperCase() : "U";
  }

  String? get profileImage => _user?["profile_image"];
}