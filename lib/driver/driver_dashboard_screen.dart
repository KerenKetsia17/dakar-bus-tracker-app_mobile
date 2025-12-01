import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/models/incident.dart';
import 'package:myapp/services/firestore_service.dart';

class DriverDashboardScreen extends StatefulWidget {
  final String driverId;
  const DriverDashboardScreen({super.key, required this.driverId});

  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
  bool _isSharingLocation = false;
  String? _selectedIncidentType;
  final _descriptionController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();

  void _toggleLocationSharing() {
    setState(() {
      _isSharingLocation = !_isSharingLocation;
    });
  }

  void _reportIncident() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Signaler un incident'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: _selectedIncidentType,
              items: const ['Panne', 'Accident', 'Trafic'].map((incident) {
                return DropdownMenuItem(value: incident, child: Text(incident));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedIncidentType = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Type d\'incident',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (optionnel)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_selectedIncidentType != null) {
                final incident = Incident(
                  type: _selectedIncidentType!,
                  description: _descriptionController.text,
                  driverId: widget.driverId,
                  timestamp: Timestamp.now(),
                );
                await _firestoreService.reportIncident(incident);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Incident signalé avec succès')),
                );
                _selectedIncidentType = null;
                _descriptionController.clear();
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            child: const Text('Envoyer', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tableau de Bord', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://i.imgur.com/3d2YJ1e.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.white,
            child: Column(
              children: [
                Text(
                  'Partage de la position : ${_isSharingLocation ? 'ACTIF' : 'INACTIF'}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _isSharingLocation ? Colors.green : Colors.red,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _toggleLocationSharing,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isSharingLocation ? Colors.red : Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    _isSharingLocation ? 'Arrêter le partage' : 'Commencer le partage',
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _reportIncident,
                  icon: const Icon(Icons.warning, color: Colors.deepPurple),
                  label: const Text('Signaler un incident', style: TextStyle(color: Colors.deepPurple, fontSize: 18)),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: const BorderSide(color: Colors.deepPurple),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
