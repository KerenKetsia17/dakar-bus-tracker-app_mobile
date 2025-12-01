import 'package:flutter/material.dart';

class DriverIncidentsScreen extends StatelessWidget {
  const DriverIncidentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Incidents'),
        backgroundColor: Colors.teal,
      ),
      body: const Center(child: Text('Écran des incidents - À implémenter')),
    );
  }
}
