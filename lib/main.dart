// lib/main.dart
import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FichadaApp());
}

class FichadaApp extends StatefulWidget {
  const FichadaApp({super.key});
  @override
  State<FichadaApp> createState() => _FichadaAppState();
}

class _FichadaAppState extends State<FichadaApp> {
  final auth = AuthService();
  bool _booting = true;

  @override
  void initState() {
    super.initState();
    auth.signInSilently().whenComplete(() {
      if (mounted) setState(() => _booting = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData.dark().copyWith(
      scaffoldBackgroundColor: const Color(0xFF0E0E0E),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF101214)),
      textTheme: ThemeData.dark().textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
    );

    return MaterialApp(
      title: 'Fichada',
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: _booting
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : (auth.currentUser == null ? LoginPage(auth: auth) : HomePage(auth: auth)),
    );
  }
}
