import 'package:cloud_firestore/cloud_firestore.dart';

/// ================== HỒ SƠ BỆNH NHÂN ==================
class Patient {
  /// 🔑 Firestore document ID
  final String? id;

  /// ===== THÔNG TIN CƠ BẢN =====
  final String fullName;
  final DateTime dateOfBirth;
  final String gender; // Nam / Nữ / Khác
  final String nationality; // Quốc gia
  final String occupation; // Nghề nghiệp
  final String email;
  final String address;
  final String province;

  Patient({
    this.id,
    required this.fullName,
    required this.dateOfBirth,
    required this.gender,
    required this.nationality,
    required this.occupation,
    required this.email,
    required this.address,
    required this.province,
  });

  // =========================================================
  // ================== FIRESTORE MAP ========================
  // =========================================================

  /// 👉 Dùng khi ADD / UPDATE Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'fullName': fullName,
      'dateOfBirth': Timestamp.fromDate(dateOfBirth),
      'gender': gender,
      'nationality': nationality,
      'occupation': occupation,
      'email': email,
      'address': address,
      'province': province,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  /// 👉 Dùng khi READ từ Firestore
  factory Patient.fromFirestore(
      String id,
      Map<String, dynamic> data,
      ) {
    return Patient(
      id: id,
      fullName: data['fullName'] ?? '',
      dateOfBirth:
      (data['dateOfBirth'] as Timestamp?)?.toDate() ??
          DateTime(2000),
      gender: data['gender'] ?? '',
      nationality: data['nationality'] ?? 'Việt Nam',
      occupation: data['occupation'] ?? '',
      email: data['email'] ?? '',
      address: data['address'] ?? '',
      province: data['province'] ?? '',
    );
  }

  // =========================================================
  // ================== COPY ================================
  // =========================================================
  Patient copyWith({
    String? id,
    String? fullName,
    DateTime? dateOfBirth,
    String? gender,
    String? nationality,
    String? occupation,
    String? email,
    String? address,
    String? province,
  }) {
    return Patient(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      nationality: nationality ?? this.nationality,
      occupation: occupation ?? this.occupation,
      email: email ?? this.email,
      address: address ?? this.address,
      province: province ?? this.province,
    );
  }

  // =========================================================
  // ================== OVERRIDE =============================
  // =========================================================
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Patient && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
