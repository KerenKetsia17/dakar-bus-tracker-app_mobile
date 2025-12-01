import 'package:flutter/material.dart';

class BusStopDetailsScreen extends StatelessWidget {
  const BusStopDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de l\'arrêt'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text('Écran des détails de l\'arrêt - À implémenter'),
      ),
    );
  }
}
