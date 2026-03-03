/// Centralized route names và paths - single source of truth
/// Tránh hard-code paths, dễ maintain và refactor
abstract final class AppRouteName {
  AppRouteName._();

  static const String splash = 'splash';
  static const String login = 'login';
  static const String home = 'home';
  static const String talker = 'talker';
}


abstract final class AppRoutePath {
  AppRoutePath._();

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String talker = '/talker';
}
