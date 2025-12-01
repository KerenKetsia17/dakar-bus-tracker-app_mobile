import 'package:flutter/material.dart';

class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gérer les Utilisateurs'),
        backgroundColor: Colors.red,
      ),
      body: const Center(
        child: Text('Écran de gestion des utilisateurs - À implémenter'),
      ),
    );
  }
}
