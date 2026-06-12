import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://jelviojpppgifzszkmtg.supabase.co',
      anonKey: 'sb_publishable_KPwBqzalzpJx-Yx3Ce_-kQ_WQHFZ4D6',
    );
  }
}