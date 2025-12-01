import 'package:flutter/material.dart';

class SendFeedbackScreen extends StatelessWidget {
  const SendFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Envoyer un avis'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(child: Text('Écran d\'envoi d\'avis - À implémenter')),
    );
  }
}
