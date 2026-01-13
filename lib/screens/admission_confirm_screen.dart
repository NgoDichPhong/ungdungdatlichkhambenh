import 'package:flutter/material.dart';
import '../models/admission.dart';
import '../services/admission_storage.dart';

class AdmissionConfirmScreen extends StatefulWidget {
  final Admission admission;

  const AdmissionConfirmScreen({
    super.key,
    required this.admission,
  });

  @override
  State<AdmissionConfirmScreen> createState() =>
      _AdmissionConfirmScreenState();
}

class _AdmissionConfirmScreenState extends State<AdmissionConfirmScreen> {
  bool _isSubmitting = false;

  Future<void> _confirm() async {
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    try {
      // ✅ LƯU NHẬP VIỆN
      await AdmissionStorage.addAdmission(widget.admission);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký nhập viện thành công'),
        ),
      );

      // ✅ QUAY LẠI MÀN TRƯỚC (AN TOÀN, KHÔNG CRASH)
      Navigator.pop(context); // confirm
      Navigator.pop(context); // quay về register (tab lịch sử vẫn giữ)
    } catch (e, s) {
      debugPrint('❌ Admission confirm error: $e');
      debugPrintStack(stackTrace: s);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Có lỗi xảy ra, vui lòng thử lại'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
          '${d.month.toString().padLeft(2, '0')}/'
          '${d.year}';

  @override
  Widget build(BuildContext context) {
    final a = widget.admission;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('Xác nhận nhập viện'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _section(
              title: 'Thông tin bệnh nhân',
              children: [
                _row('Họ tên', a.fullName),
                _row('Ngày sinh', _formatDate(a.dateOfBirth)),
                _row('Giới tính', a.gender),
                _row('Tỉnh / TP', a.province),
                _row('SĐT', a.phone),
              ],
            ),
            _section(
              title: 'Thông tin nhập viện',
              children: [
                _row('Chuyên khoa', a.specialty),
                _row('Ngày nhập viện', _formatDate(a.admissionDate)),
                _row('Lý do', a.reason),
                _row('Trạng thái', 'Chờ xác nhận'),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed:
                    _isSubmitting ? null : () => Navigator.pop(context),
                    child: const Text('Quay lại'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _confirm,
                    child: _isSubmitting
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Text('Xác nhận'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _section({
    required String title,
    required List<Widget> children,
  }) {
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
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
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
