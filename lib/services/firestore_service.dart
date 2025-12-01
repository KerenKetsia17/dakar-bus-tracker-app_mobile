import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/models/incident.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> reportIncident(Incident incident) {
    return _db.collection('incidents').add(incident.toFirestore());
  }
}
