import 'package:flutter/material.dart';
import 'package:self_study_mate/auth/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://hzqqvfjtrpeomfmulqqw.supabase.co',
    anonKey: 'sb_publishable_L7G6NmKKDj0_1c5Kb4XpSQ_5P_bcrDf',
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
