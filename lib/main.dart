import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'screens/homescreen.dart';
import 'screens/CandidateListScreen.dart';
import 'screens/votingscreen.dart';
import 'screens/profile_screen.dart';
import 'screens/ElectionResultScreen.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const SecureBallotApp());
}

class SecureBallotApp extends StatelessWidget {
  const SecureBallotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SecureBallot',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D57A1)),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D57A1),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/home': (_) => HomeScreen(),
        '/candidates': (_) => CandidateListScreen(),
        '/voting': (_) => VotingScreen(),
        '/profile': (_) => ProfileScreen(),
        '/results': (_) => const ElectionResultScreen(),
      },
    );
  }
}
