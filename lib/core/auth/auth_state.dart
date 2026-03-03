import 'package:flutter/foundation.dart';

/// Simple auth state cho demo - thay bằng Cubit/Riverpod khi tích hợp thực tế
/// GoRouter dùng RefreshListenable để rebuild redirect khi auth thay đổi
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
