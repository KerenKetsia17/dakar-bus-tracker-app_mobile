import 'package:flutter/material.dart';

class AdminLinesScreen extends StatelessWidget {
  const AdminLinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Admin', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildHeader(),
          const Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    'Gestion des lignes et arrêts',
                    style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  LineCard(
                    lineName: 'Ligne 1',
                    start: 'Place Indépendance',
                    end: 'Parcelles',
                    busCount: 2,
                    stopCount: 15,
                    isActive: true,
                    lineColor: Colors.red,
                  ),
                  SizedBox(height: 16),
                  LineCard(
                    lineName: 'Ligne 2',
                    start: 'Yoff',
                    end: 'Plateau',
                    busCount: 1,
                    stopCount: 12,
                    isActive: true,
                    lineColor: Colors.blue,
                  ),
                   SizedBox(height: 16),
                  LineCard(
                    lineName: 'Ligne 3',
                    start: 'Guediawaye',
                    end: 'Aéroport',
                    busCount: 3,
                    stopCount: 18,
                    isActive: true,
                    lineColor: Colors.green,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      color: Colors.deepPurple,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Interface Ad...',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                'Supervision et gestion ...',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.deepPurple),
            label: const Text('Déconnexion'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.deepPurple,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LineCard extends StatelessWidget {
  final String lineName;
  final String start;
  final String end;
  final int busCount;
  final int stopCount;
  final bool isActive;
  final Color lineColor;

  const LineCard({
    super.key,
    required this.lineName,
    required this.start,
    required this.end,
    required this.busCount,
    required this.stopCount,
    required this.isActive,
    required this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: lineColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(lineName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(icon: const Icon(Icons.edit, color: Colors.grey), onPressed: () {}),
                IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () {}),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(start, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, color: Colors.grey, size: 16),
                const SizedBox(width: 8),
                Text(end, style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.directions_bus, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text('$busCount bus'),
                const SizedBox(width: 16),
                const Icon(Icons.add, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text('$stopCount arrêts'),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.black : Colors.grey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isActive ? 'Active' : 'Inactive',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
