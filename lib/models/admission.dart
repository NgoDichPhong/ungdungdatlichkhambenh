import 'package:cloud_firestore/cloud_firestore.dart';

/// ================== TRẠNG THÁI ==================
enum AdmissionStatus { pending, confirmed, cancelled }

/// ================== HÌNH THỨC ==================
enum AdmissionType {
  voluntary,       // Tự nguyện
  doctorRequest,   // Yêu cầu của bác sĩ
}

/// ================== EXTENSION HIỂN THỊ ==================
extension AdmissionTypeX on AdmissionType {
  String get label {
    switch (this) {
      case AdmissionType.voluntary:
        return 'Tự nguyện';
      case AdmissionType.doctorRequest:
        return 'Yêu cầu của bác sĩ';
    }
  }
}

extension AdmissionStatusX on AdmissionStatus {
  String get label {
    switch (this) {
      case AdmissionStatus.pending:
        return 'Chờ xác nhận';
      case AdmissionStatus.confirmed:
        return 'Đã xác nhận';
      case AdmissionStatus.cancelled:
        return 'Đã huỷ';
    }
  }
}

class Admission {
  final String? id;
  final String userId;

  final String fullName;
  final DateTime dateOfBirth;
  final String gender;
  final String address;
  final String province;
  final String phone;
  final String identityNumber;

  final String specialty;
  final DateTime admissionDate;
  final String reason;
  final AdmissionType admissionType;

  final String emergencyName;
  final String emergencyRelation;
  final String emergencyPhone;

  final bool hasInsurance;
  final String insuranceNumber;
  final String medicalHistory;

  final AdmissionStatus status;
  final DateTime createdAt;

  Admission({
    this.id,
    required this.userId,
    required this.fullName,
    required this.dateOfBirth,
    required this.gender,
    required this.address,
    required this.province,
    required this.phone,
    required this.identityNumber,
    required this.specialty,
    required this.admissionDate,
    required this.reason,
    required this.admissionType,
    required this.emergencyName,
    required this.emergencyRelation,
    required this.emergencyPhone,
    required this.hasInsurance,
    String? insuranceNumber,
    String? medicalHistory,
    AdmissionStatus? status,
    DateTime? createdAt,
  })  : insuranceNumber = insuranceNumber ?? '',
        medicalHistory = medicalHistory ?? '',
        status = status ?? AdmissionStatus.pending,
        createdAt = createdAt ?? DateTime.now();

  /// ================== TO FIRESTORE ==================
  Map<String, dynamic> toFirestore() => {
    'userId': userId,
    'fullName': fullName,
    'dateOfBirth': Timestamp.fromDate(dateOfBirth),
    'gender': gender,
    'address': address,
    'province': province,
    'phone': phone,
    'identityNumber': identityNumber,
    'specialty': specialty,
    'admissionDate': Timestamp.fromDate(admissionDate),
    'reason': reason,
    'admissionType': admissionType.name, // voluntary | doctorRequest
    'emergencyName': emergencyName,
    'emergencyRelation': emergencyRelation,
    'emergencyPhone': emergencyPhone,
    'hasInsurance': hasInsurance,
    'insuranceNumber': insuranceNumber,
    'medicalHistory': medicalHistory,
    'status': status.name, // pending | confirmed | cancelled
    'createdAt': Timestamp.fromDate(createdAt),
  };

  /// ================== FROM FIRESTORE ==================
  factory Admission.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Admission.fromMap(data, id: doc.id);
  }

  /// ================== FROM MAP ==================
  factory Admission.fromMap(Map<String, dynamic> map, {String? id}) {
    DateTime parse(dynamic v) {
      if (v is Timestamp) return v.toDate();
      if (v is String) return DateTime.tryParse(v) ?? DateTime.now();
      return DateTime.now();
    }

    AdmissionType parseType(String? v) {
      if (v == null) return AdmissionType.voluntary;
      return AdmissionType.values.any((e) => e.name == v)
          ? AdmissionType.values.byName(v)
          : AdmissionType.voluntary;
    }

    AdmissionStatus parseStatus(String? v) {
      if (v == null) return AdmissionStatus.pending;
      return AdmissionStatus.values.any((e) => e.name == v)
          ? AdmissionStatus.values.byName(v)
          : AdmissionStatus.pending;
    }

    return Admission(
      id: id,
      userId: map['userId'] ?? '',
      fullName: map['fullName'] ?? '',
      dateOfBirth: parse(map['dateOfBirth']),
      gender: map['gender'] ?? '',
      address: map['address'] ?? '',
      province: map['province'] ?? '',
      phone: map['phone'] ?? '',
      identityNumber: map['identityNumber'] ?? '',
      specialty: map['specialty'] ?? '',
      admissionDate: parse(map['admissionDate']),
      reason: map['reason'] ?? '',
      admissionType: parseType(map['admissionType']),
      emergencyName: map['emergencyName'] ?? '',
      emergencyRelation: map['emergencyRelation'] ?? '',
      emergencyPhone: map['emergencyPhone'] ?? '',
      hasInsurance: map['hasInsurance'] ?? false,
      insuranceNumber: map['insuranceNumber'],
      medicalHistory: map['medicalHistory'],
      status: parseStatus(map['status']),
      createdAt: parse(map['createdAt']),
    );
  }

  /// ================== COPY ==================
  Admission copyWith({
    String? id,
    AdmissionStatus? status,
    DateTime? createdAt,
  }) {
    return Admission(
      id: id ?? this.id,
      userId: userId,
      fullName: fullName,
      dateOfBirth: dateOfBirth,
      gender: gender,
      address: address,
      province: province,
      phone: phone,
      identityNumber: identityNumber,
      specialty: specialty,
      admissionDate: admissionDate,
      reason: reason,
      admissionType: admissionType,
      emergencyName: emergencyName,
      emergencyRelation: emergencyRelation,
      emergencyPhone: emergencyPhone,
      hasInsurance: hasInsurance,
      insuranceNumber: insuranceNumber,
      medicalHistory: medicalHistory,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
