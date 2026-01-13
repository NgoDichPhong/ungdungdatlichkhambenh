import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/patient.dart';

class PatientStorage {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _collection = 'patients';

  /// ================== ADD / UPDATE ==================
  static Future<void> save(Patient patient) async {
    if (patient.id == null) {
      // ➕ THÊM MỚI
      await _db.collection(_collection).add(patient.toFirestore());
    } else {
      // ✏️ CẬP NHẬT
      await _db
          .collection(_collection)
          .doc(patient.id)
          .update(patient.toFirestore());
    }
  }

  /// ================== GET ALL ==================
  static Future<List<Patient>> getAllPatients() async {
    final snapshot = await _db
        .collection(_collection)
        .orderBy('fullName')
        .get();

    return snapshot.docs
        .map((doc) => Patient.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  /// ================== DELETE ==================
  static Future<void> delete(String id) async {
    await _db.collection(_collection).doc(id).delete();
  }
}
