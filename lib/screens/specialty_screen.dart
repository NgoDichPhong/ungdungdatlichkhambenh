import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/patient.dart';
import 'select_date_screen.dart';

class SpecialtyScreen extends StatefulWidget {
  final Patient patient;

  const SpecialtyScreen({
    super.key,
    required this.patient,
  });

  @override
  State<SpecialtyScreen> createState() => _SpecialtyScreenState();
}

class _SpecialtyScreenState extends State<SpecialtyScreen> {
  String? selectedSpecialty;

  @override
  Widget build(BuildContext context) {
    final specialties = doctorsBySpecialty.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chọn Chuyên Khoa'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: specialties.length,
          itemBuilder: (context, index) {
            final specialty = specialties[index];
            final isSelected = selectedSpecialty == specialty;

            return InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() => selectedSpecialty = specialty);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? Colors.blue
                        : Colors.grey.shade300,
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    /// ICON INFO
                    GestureDetector(
                      onTap: () =>
                          _showSpecialtyInfo(context, specialty),
                      child: const CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.blue,
                        child: Icon(
                          Icons.info,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    /// TÊN CHUYÊN KHOA
                    Expanded(
                      child: Text(
                        specialty,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ),

                    if (isSelected)
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),

      /// ===== NÚT TIẾP TỤC =====
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: selectedSpecialty == null
                ? null
                : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SelectDateScreen(
                    patient: widget.patient,
                    specialty: selectedSpecialty!,
                  ),
                ),
              );
            },
            child: const Text('Tiếp tục'),
          ),
        ),
      ),
    );
  }

  /// ================= POPUP INFO =================
  void _showSpecialtyInfo(BuildContext context, String specialty) {
    final info = specialtyInfo[specialty];

    if (info == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chưa có thông tin chuyên khoa')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                specialty,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 12),
              Text(info['description'] ?? ''),
              const SizedBox(height: 8),
              Text(info['note'] ?? ''),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Đóng'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
