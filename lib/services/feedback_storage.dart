import 'package:cloud_firestore/cloud_firestore.dart';

class FeedbackStorage {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  /// Lưu phản hồi vào hồ sơ bệnh nhân
  static Future<void> addFeedback({
    required String patientId,
    required String type,
    required List<String> topics,
    required String content,
  }) async {
    await _firestore
        .collection('patients')
        .doc(patientId)
        .collection('feedbacks')
        .add({
      'type': type,
      'topics': topics,
      'content': content,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
