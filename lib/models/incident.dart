import 'package:cloud_firestore/cloud_firestore.dart';

class Incident {
  final String? id;
  final String type;
  final String? description;
  final String driverId;
  final Timestamp timestamp;
  final String status;

  Incident({
    this.id,
    required this.type,
    this.description,
    required this.driverId,
    required this.timestamp,
    this.status = 'reported',
  });

  factory Incident.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Incident(
      id: doc.id,
      type: data['type'] ?? '',
      description: data['description'] ?? '',
      driverId: data['driverId'] ?? '',
      timestamp: data['timestamp'] ?? Timestamp.now(),
      status: data['status'] ?? 'reported',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'type': type,
      'description': description,
      'driverId': driverId,
      'timestamp': timestamp,
      'status': status,
    };
  }
}
