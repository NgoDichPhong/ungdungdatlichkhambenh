import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/admission.dart';

class AdmissionStorage {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static final CollectionReference _collection =
  _firestore.collection('admissions');

  /// ================== ADD ==================
  static Future<void> addAdmission(Admission admission) async {
    final docRef = _collection.doc();

    final newAdmission = admission.copyWith(
      id: docRef.id,
      status: AdmissionStatus.pending,
      createdAt: DateTime.now(),
    );

    await docRef.set(newAdmission.toFirestore());
  }

  /// ================== STREAM BY STATUS ==================
  static Stream<List<Admission>> streamByStatus({
    required String userId,
    required AdmissionStatus status,
  }) {
    return _collection
        .where('userId', isEqualTo: userId)
        .where('status', isEqualTo: status.name)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((e) => Admission.fromFirestore(e)).toList());
  }

  /// ================== STREAM BY ID ==================
  static Stream<Admission?> streamById(String admissionId) {
    return _collection.doc(admissionId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return Admission.fromFirestore(doc);
    });
  }

  /// ================== UPDATE STATUS ==================
  static Future<void> updateStatus(
      String admissionId,
      AdmissionStatus status,
      ) async {
    await _collection.doc(admissionId).update({
      'status': status.name,
    });
  }

  /// ================== DELETE ==================
  static Future<void> delete(String admissionId) async {
    await _collection.doc(admissionId).delete();
  }
}
