import 'package:flutter/material.dart';

class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
        backgroundColor: Colors.red,
      ),
      body: const Center(
        child: Text(
          'Écran des paramètres de l\'administrateur - À implémenter',
        ),
      ),
    );
  }
}
