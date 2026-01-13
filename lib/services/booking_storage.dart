import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/booking.dart';

class BookingStorage {
  static final CollectionReference _collection =
  FirebaseFirestore.instance.collection('bookings');

  // =========================================================
  // ================== ADD BOOKING ==========================
  // =========================================================
  /// Tạo phiếu đặt khám → mặc định PENDING
  static Future<String> addBooking(Booking booking) async {
    final docRef = _collection.doc();

    await docRef.set(
      booking.copyWith(status: BookingStatus.pending).toMap(),
    );

    return docRef.id;
  }

  // =========================================================
  // ================== STREAM BY STATUS =====================
  // =========================================================
  /// Stream booking theo user + trạng thái
  static Stream<List<Booking>> streamByStatus({
    required String userId,
    required BookingStatus status,
  }) {
    return _collection
        .where('userId', isEqualTo: userId)
        .where('status', isEqualTo: status.name)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
          snapshot.docs.map(Booking.fromFirestore).toList(),
    );
  }

  // =========================================================
  // ================== UPDATE STATUS ========================
  // =========================================================
  /// Cập nhật trạng thái:
  /// - pending → confirmed
  /// - pending → cancelled
  static Future<void> updateStatus(
      String bookingId,
      BookingStatus status,
      ) async {
    await _collection.doc(bookingId).update({
      'status': status.name,
    });
  }

  // =========================================================
  // ================== CANCEL BOOKING ======================
  // =========================================================
  static Future<void> cancelBooking(String bookingId) async {
    await updateStatus(bookingId, BookingStatus.cancelled);
  }

  // =========================================================
  // ================== CONFIRM BOOKING ======================
  // =========================================================
  static Future<void> confirmBooking(String bookingId) async {
    await updateStatus(bookingId, BookingStatus.confirmed);
  }

  // =========================================================
  // ================== GET BY ID ============================
  // =========================================================
  static Stream<Booking> streamById(String bookingId) {
    return _collection.doc(bookingId).snapshots().map(
          (doc) => Booking.fromFirestore(doc),
    );
  }

  // =========================================================
  // ================== DELETE ===============================
  // =========================================================
  static Future<void> delete(String bookingId) async {
    await _collection.doc(bookingId).delete();
  }
}
