import 'package:flutter/foundation.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String? _email;

  bool get isAuthenticated => _isAuthenticated;
  String? get email => _email;

  void login(String email, String password) {
    if (email.isNotEmpty && password.isNotEmpty) {
      _email = email;
      _isAuthenticated = true;
      notifyListeners();
    }
  }

  void logout() {
    _email = null;
    _isAuthenticated = false;
    notifyListeners();
  }
}
