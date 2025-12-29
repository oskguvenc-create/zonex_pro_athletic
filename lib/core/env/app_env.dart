class AppEnv {
  static const bool isProd = false;

  static String get env => isProd ? 'prod' : 'dev';
}
