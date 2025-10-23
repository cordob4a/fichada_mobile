// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import '../auth_service.dart';

class HomePage extends StatelessWidget {
  final AuthService auth;
  const HomePage({super.key, required this.auth});

  @override
  Widget build(BuildContext context) {
    final email = auth.email ?? 'Usuario';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        backgroundColor: const Color(0xFF101214),
      ),
      backgroundColor: const Color(0xFF0E0E0E),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Hola, $email',
                style: const TextStyle(color: Color(0xFF05B1FF), fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () async {
                await auth.signOut();
                Navigator.of(context).pop(); // vuelve al login
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white70,
                side: const BorderSide(color: Colors.white24),
              ),
              child: const Text('Cerrar sesión'),
            ),
          ],
        ),
      ),
    );
  }
}
