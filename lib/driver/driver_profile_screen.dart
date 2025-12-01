import 'package:flutter/material.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil du Conducteur'),
        backgroundColor: Colors.teal,
      ),
      body: const Center(
        child: Text('Écran du profil du conducteur - À implémenter'),
      ),
    );
  }
}
