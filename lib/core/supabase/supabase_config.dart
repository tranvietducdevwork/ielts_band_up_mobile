import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Initialize Supabase with config from environment variables (.env)
///
/// Requires .env file with:
/// - SUPABASE_URL
/// - SUPABASE_ANON_KEY
///
/// Copy from .env.example and fill in actual values.
Future<void> initSupabase() async {
  await dotenv.load(fileName: '.env');

  final url = dotenv.env['SUPABASE_URL'];
  final anonKey = dotenv.env['SUPABASE_ANON_KEY'];

  if (url == null || url.isEmpty || anonKey == null || anonKey.isEmpty) {
    throw StateError(
      'SUPABASE_URL and SUPABASE_ANON_KEY must be configured in .env. '
      'See .env.example for reference.',
    );
  }

  await Supabase.initialize(
    url: url,
    anonKey: anonKey,
  );
}

/// Access Supabase client after initialization
SupabaseClient get supabase => Supabase.instance.client;
