import 'package:flutter/foundation.dart';

/// Simple auth state for demo - replace with Cubit/Riverpod for production
/// GoRouter uses RefreshListenable to rebuild redirect when auth changes
class AuthState extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
