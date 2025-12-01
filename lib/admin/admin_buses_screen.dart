import 'package:flutter/material.dart';

class AdminBusesScreen extends StatelessWidget {
  const AdminBusesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gérer les Bus'),
        backgroundColor: Colors.red,
      ),
      body: const Center(
        child: Text('Écran de gestion des bus - À implémenter'),
      ),
    );
  }
}
