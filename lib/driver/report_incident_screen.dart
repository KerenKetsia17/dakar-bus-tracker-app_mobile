import 'package:flutter/material.dart';

class ReportIncidentScreen extends StatelessWidget {
  const ReportIncidentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Signaler un Incident'),
        backgroundColor: Colors.teal,
      ),
      body: const Center(
        child: Text('Écran de signalement d\'incident - À implémenter'),
      ),
    );
  }
}
