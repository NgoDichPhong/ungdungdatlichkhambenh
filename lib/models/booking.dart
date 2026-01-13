import 'package:cloud_firestore/cloud_firestore.dart';

/// ================== TRẠNG THÁI ĐẶT KHÁM ==================
enum BookingStatus {
  pending,    // đã đặt – chờ xác nhận
  confirmed,  // đã xác nhận
  cancelled,  // đã huỷ
}

/// ================== PHIẾU ĐẶT KHÁM ==================
class Booking {
  /// 🔑 Firestore documentId
  final String? id;

  /// 🔥 Mã phiếu khám (PK20250101-xxxx)
  final String bookingCode;

  /// 🔐 User Firebase
  final String userId;

  /// ===== THÔNG TIN KHÁM =====
  final String specialty;
  final String doctor;

  /// ===== THÔNG TIN BỆNH NHÂN =====
  final String fullName;
  final DateTime dateOfBirth;
  final String gender;
  final String nationality;
  final String occupation;
  final String email;
  final String address;
  final String province;

  /// ===== THỜI GIAN =====
  final DateTime date;
  final String session;
  final String time;

  /// ===== TRẠNG THÁI =====
  final BookingStatus status;

  /// ===== THỜI GIAN TẠO =====
  final DateTime createdAt;

  const Booking({
    this.id,
    required this.bookingCode,
    required this.userId,
    required this.specialty,
    required this.doctor,
    required this.fullName,
    required this.dateOfBirth,
    required this.gender,
    required this.nationality,
    required this.occupation,
    required this.email,
    required this.address,
    required this.province,
    required this.date,
    required this.session,
    required this.time,
    this.status = BookingStatus.pending, // ✅ MẶC ĐỊNH ĐÚNG
    required this.createdAt,
  });

  // =========================================================
  // ================== FIRESTORE MAP ========================
  // =========================================================

  Map<String, dynamic> toMap() {
    return {
      'bookingCode': bookingCode,
      'userId': userId,
      'specialty': specialty,
      'doctor': doctor,
      'fullName': fullName,
      'dateOfBirth': Timestamp.fromDate(dateOfBirth),
      'gender': gender,
      'nationality': nationality,
      'occupation': occupation,
      'email': email,
      'address': address,
      'province': province,
      'date': Timestamp.fromDate(date),
      'session': session,
      'time': time,
      'status': status.name, // pending | confirmed | cancelled
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // =========================================================
  // ================== FROM FIRESTORE ========================
  // =========================================================

  factory Booking.fromFirestore(DocumentSnapshot doc) {
    final map = doc.data() as Map<String, dynamic>;

    return Booking(
      id: doc.id,
      bookingCode: map['bookingCode'] ?? '',
      userId: map['userId'] ?? '',
      specialty: map['specialty'] ?? '',
      doctor: map['doctor'] ?? '',
      fullName: map['fullName'] ?? '',
      dateOfBirth:
      (map['dateOfBirth'] as Timestamp?)?.toDate() ??
          DateTime(2000, 1, 1),
      gender: map['gender'] ?? '',
      nationality: map['nationality'] ?? '',
      occupation: map['occupation'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      province: map['province'] ?? '',
      date:
      (map['date'] as Timestamp?)?.toDate() ??
          DateTime.now(),
      session: map['session'] ?? '',
      time: map['time'] ?? '',
      status: BookingStatus.values.firstWhere(
            (e) => e.name == map['status'],
        orElse: () => BookingStatus.pending, // ✅ fallback an toàn
      ),
      createdAt:
      (map['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.now(),
    );
  }

  // =========================================================
  // ================== COPY WITH =============================
  // =========================================================

  Booking copyWith({
    String? id,
    BookingStatus? status,
  }) {
    return Booking(
      id: id ?? this.id,
      bookingCode: bookingCode,
      userId: userId,
      specialty: specialty,
      doctor: doctor,
      fullName: fullName,
      dateOfBirth: dateOfBirth,
      gender: gender,
      nationality: nationality,
      occupation: occupation,
      email: email,
      address: address,
      province: province,
      date: date,
      session: session,
      time: time,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}
