import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/inicio.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initializeSupabase();
  runApp(const MyApp());
}

Future<void> _initializeSupabase() async {
  const supabaseUrl = 'https://lkqfsnztghvpgnikhyte.supabase.co';
  const supabasePublishableKey =
      'sb_publishable_9gLuUphHYXRKUE1ERezfWg_3PIb0B6m';

  await Supabase.initialize(
    url: supabaseUrl,
    publishableKey: supabasePublishableKey,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const Inicio());
  }
}
