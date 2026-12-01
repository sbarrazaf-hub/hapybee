import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _uid => _auth.currentUser!.uid;

  // Obtener perfil del niño asociado al apoderado actual
  Stream<QuerySnapshot<Map<String, dynamic>>> getChildrenStream() {
    return _db
        .collection('children')
        .where('parentUid', isEqualTo: _uid)
        .limit(1)
        .snapshots();
  }

  // Crear o actualizar perfil infantil
  Future<void> saveChildProfile({
    String? childId,
    required String name,
    required int age,
    required String ageGroup,
  }) async {
    final data = {
      'parentUid': _uid,
      'name': name.trim(),
      'age': age,
      'ageGroup': ageGroup,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (childId == null) {
      data['createdAt'] = FieldValue.serverTimestamp();
      await _db.collection('children').add(data);
    } else {
      await _db.collection('children').doc(childId).update(data);
    }
  }

  // Guardar sesión de cepillado completada con evidencia fotográfica
  Future<void> saveBrushingSession({
    required String childId,
    required String childName,
    required int durationSeconds,
    required String photoBase64,
  }) async {
    await _db.collection('brushing_sessions').add({
      'parentUid': _uid,
      'childId': childId,
      'childName': childName,
      'durationSeconds': durationSeconds,
      'status': 'completed',
      'photoBase64': photoBase64,
      'completedAt': FieldValue.serverTimestamp(),
    });
  }

  // Obtener historial de sesiones del apoderado
  Stream<QuerySnapshot<Map<String, dynamic>>> getSessionsStream() {
    return _db
        .collection('brushing_sessions')
        .where('parentUid', isEqualTo: _uid)
        .orderBy('completedAt', descending: true)
        .snapshots();
  }
}
