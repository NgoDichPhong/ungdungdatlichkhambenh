import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/booking.dart';
import '../models/patient.dart';
import '../services/booking_storage.dart';
import 'booking_result_screen.dart';

class BookingConfirmScreen extends StatefulWidget {
  final Patient patient;
  final String specialty;
  final String doctor;
  final DateTime date;
  final String session;
  final String time;

  const BookingConfirmScreen({
    super.key,
    required this.patient,
    required this.specialty,
    required this.doctor,
    required this.date,
    required this.session,
    required this.time,
  });

  @override
  State<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends State<BookingConfirmScreen> {
  bool _isSubmitting = false;

  /// ================== TẠO MÃ PHIẾU KHÁM ==================
  String _generateBookingCode() {
    final now = DateTime.now();
    return 'PK'
        '${now.year}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}'
        '-'
        '${now.millisecondsSinceEpoch.toString().substring(7)}';
  }

  /// ================== XÁC NHẬN ĐẶT KHÁM ==================
  Future<void> _confirmBooking() async {
    if (_isSubmitting) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng đăng nhập')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final booking = Booking(
        bookingCode: _generateBookingCode(),

        // ===== THÔNG TIN KHÁM =====
        specialty: widget.specialty,
        doctor: widget.doctor,
        date: widget.date,
        session: widget.session,
        time: widget.time,

        // ===== BỆNH NHÂN =====
        fullName: widget.patient.fullName,
        dateOfBirth: widget.patient.dateOfBirth,
        gender: widget.patient.gender,
        province: widget.patient.province,
        email: widget.patient.email,
        address: widget.patient.address,
        nationality: widget.patient.nationality,
        occupation: widget.patient.occupation,

        // ===== HỆ THỐNG =====
        status: BookingStatus.pending, // 🔥 CHUẨN LOGIC
        userId: user.uid,
        createdAt: DateTime.now(),
      );

      /// 🔥 LƯU FIRESTORE
      final bookingId = await BookingStorage.addBooking(booking);

      if (!mounted) return;

      /// 🔥 CHỈ TRUYỀN ID (REALTIME FIREBASE)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BookingResultScreen(
            bookingId: bookingId,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đặt lịch thất bại. Vui lòng thử lại'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
          '${d.month.toString().padLeft(2, '0')}/'
          '${d.year}';

  /// ================== UI ==================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('Xác nhận đặt khám'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _sectionCard(
              title: 'Thông tin khám',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('Chuyên khoa', widget.specialty),
                  _infoRow('Bác sĩ', widget.doctor),
                  _infoRow('Ngày khám', _formatDate(widget.date)),
                  _infoRow('Buổi khám', widget.session),
                  _infoRow('Giờ khám', widget.time),
                ],
              ),
            ),
            _sectionCard(
              title: 'Thông tin bệnh nhân',
              child: Column(
                children: [
                  _infoRow('Họ tên', widget.patient.fullName),
                  _infoRow(
                    'Ngày sinh',
                    _formatDate(widget.patient.dateOfBirth),
                  ),
                  _infoRow('Giới tính', widget.patient.gender),
                  _infoRow('Nghề nghiệp', widget.patient.occupation),
                  _infoRow('Email', widget.patient.email),
                  _infoRow('Địa chỉ', widget.patient.address),
                  _infoRow('Tỉnh / TP', widget.patient.province),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _confirmBooking,
                child: _isSubmitting
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text(
                  'Xác nhận đặt khám',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================== COMPONENT ==================
  Widget _sectionCard({required String title, required Widget child}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
