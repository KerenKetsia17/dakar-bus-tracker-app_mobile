import 'package:flutter/material.dart';

class BusDetailsScreen extends StatelessWidget {
  const BusDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de la Ligne'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text('Écran des détails de la ligne - À implémenter'),
      ),
    );
  }
}
