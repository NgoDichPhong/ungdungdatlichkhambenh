import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../services/booking_storage.dart';

class BookingResultScreen extends StatelessWidget {
  final String bookingId;

  const BookingResultScreen({
    super.key,
    required this.bookingId,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Booking>(
      stream: BookingStorage.streamById(bookingId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final booking = snapshot.data!;

        return Scaffold(
          backgroundColor: const Color(0xFFF6F7FB),
          appBar: AppBar(
            title: const Text('Chi tiết đặt khám'),
            centerTitle: true,
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildStatusHeader(booking.status),
                const SizedBox(height: 20),
                _buildInfoCard(booking),
                const SizedBox(height: 24),
                _buildHomeButton(context),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // ================== STATUS HEADER ========================
  // =========================================================

  Widget _buildStatusHeader(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return _statusUI(
          icon: Icons.check_circle,
          color: Colors.green,
          text: 'Đặt khám thành công',
        );

      case BookingStatus.confirmed:
        return _statusUI(
          icon: Icons.medical_services,
          color: Colors.orange,
          text: 'Đã khám bệnh',
        );

      case BookingStatus.cancelled:
        return _statusUI(
          icon: Icons.cancel,
          color: Colors.red,
          text: 'Đã huỷ đặt khám',
        );
    }
  }

  Widget _statusUI({
    required IconData icon,
    required Color color,
    required String text,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 80, color: color),
        ),
        const SizedBox(height: 12),
        Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  // =========================================================
  // ================== INFO CARD ============================
  // =========================================================

  Widget _buildInfoCard(Booking booking) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Thông tin bệnh nhân'),
            _row('Họ tên', booking.fullName),
            _row(
              'Ngày sinh',
              '${booking.dateOfBirth.day}/${booking.dateOfBirth.month}/${booking.dateOfBirth.year}',
            ),
            _row('Giới tính', booking.gender),
            _row('Tỉnh / Thành phố', booking.province),

            const SizedBox(height: 16),
            const Divider(),

            _sectionTitle('Thông tin khám'),
            _row('Mã phiếu khám', booking.bookingCode, highlight: true),
            _row('Chuyên khoa', booking.specialty),
            _row('Bác sĩ', booking.doctor),
            _row(
              'Ngày khám',
              '${booking.date.day}/${booking.date.month}/${booking.date.year}',
            ),
            _row('Buổi khám', booking.session),
            _row('Giờ khám', booking.time),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // ================== HOME BUTTON ==========================
  // =========================================================

  Widget _buildHomeButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.home),
        label: const Text(
          'Về trang chủ',
          style: TextStyle(fontSize: 16),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
    );
  }

  // =========================================================
  // ================== COMPONENTS ===========================
  // =========================================================

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _row(
      String title,
      String value, {
        bool highlight = false,
      }) {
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
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight:
                highlight ? FontWeight.bold : FontWeight.normal,
                color: highlight ? Colors.blue : Colors.black87,
                letterSpacing: highlight ? 1.1 : 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
