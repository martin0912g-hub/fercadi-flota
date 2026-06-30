import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'flota_login_screen.dart';
import 'flota_screen.dart';

const _supabaseUrl     = 'https://mmjzyqvjdwhzefbaiums.supabase.co';
const _supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1tanp5cXZqZHdoemVmYmFpdW1zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg4NzMyMzAsImV4cCI6MjA5NDQ0OTIzMH0.5RC11kFCcKtPCeHFarByZDc9zzVBBvsZPYlI5Ed-PNM';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: _supabaseUrl, anonKey: _supabaseAnonKey);
  runApp(const FlotaApp());
}

final _router = GoRouter(
  initialLocation: '/flota-login',
  routes: [
    GoRoute(path: '/flota-login', builder: (context, state) => const FlotaLoginScreen()),
    GoRoute(path: '/flota',       builder: (context, state) => const FlotaScreen()),
  ],
);

class FlotaApp extends StatelessWidget {
  const FlotaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GOGO Flota',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      routerConfig: _router,
    );
  }
}
