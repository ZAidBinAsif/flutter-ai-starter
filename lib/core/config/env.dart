class Env {
  const Env._();

  static const String appFlavor = String.fromEnvironment(
    'APP_FLAVOR',
    defaultValue: 'dev',
  );

  static const bool enableSupabase = bool.fromEnvironment('ENABLE_SUPABASE');
}
