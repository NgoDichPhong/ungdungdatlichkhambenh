import 'package:flutter/material.dart';
import '../models/admission.dart';
import '../services/admission_storage.dart';

class AdmissionDetailScreen extends StatelessWidget {
  final String admissionId;

  const AdmissionDetailScreen({
    super.key,
    required this.admissionId,
  });

  Color statusColor(AdmissionStatus s) {
    switch (s) {
      case AdmissionStatus.pending:
        return Colors.orange;
      case AdmissionStatus.confirmed:
        return Colors.green;
      case AdmissionStatus.cancelled:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phiếu đăng ký nhập viện'),
      ),
      body: StreamBuilder<Admission?>(
        stream: AdmissionStorage.streamById(admissionId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text('Phiếu đăng ký không tồn tại'),
            );
          }

          final a = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// ===== TRẠNG THÁI =====
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: statusColor(a.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info, color: statusColor(a.status)),
                      const SizedBox(width: 8),
                      Text(
                        a.status.label,
                        style: TextStyle(
                          color: statusColor(a.status),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// ===== THÔNG TIN BỆNH NHÂN =====
                const Text(
                  'Thông tin bệnh nhân',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Divider(),

                _item('Họ tên', a.fullName),
                _item('Giới tính', a.gender),
                _item('Ngày sinh', _date(a.dateOfBirth)),
                _item('SĐT', a.phone),
                _item('Địa chỉ', a.province),

                const SizedBox(height: 20),

                /// ===== THÔNG TIN NHẬP VIỆN =====
                const Text(
                  'Thông tin nhập viện',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Divider(),

                _item('Chuyên khoa', a.specialty),
                _item('Ngày nhập viện', _date(a.admissionDate)),
                _item('Lý do', a.reason),
                _item('Hình thức', a.admissionType.label),

                const SizedBox(height: 20),

                /// ===== NGƯỜI LIÊN HỆ =====
                const Text(
                  'Người liên hệ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Divider(),

                _item('Họ tên', a.emergencyName),
                _item('Quan hệ', a.emergencyRelation),
                _item('SĐT', a.emergencyPhone),
              ],
            ),
          );
        },
      ),
    );
  }

  String _date(DateTime d) =>
      '${d.day}/${d.month}/${d.year}';

  Widget _item(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
